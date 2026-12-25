"""Use Clang for C semantics and LLVM for data layout. No host code is linked."""
import ast
import os
import re
import subprocess
import tempfile
from common import HERE
from pathlib import Path
import llvmlite.binding as llvm
from backend import Function

llvm.initialize_native_target()
llvm.initialize_native_asmprinter()


def globals_asm(ir, module):
    if not any(module.global_variables):
        return []
    # Only types and data go to LLVM's little-endian ILP32 serializer.
    lines = []
    for line in ir.splitlines():
        if line.startswith(('target ', '%')):
            lines.append(line)
        if line.startswith('@') and not line.startswith('@llvm.'):
            if ' alias ' in line or 'thread_local' in line:
                raise ValueError('unsupported global '+line)
            lines.append(re.sub(r'^(@\S+ = )(private |internal )', r'\1',line))
    lines.extend(f'declare void @{f.name}()' for f in module.functions if not f.name.startswith('llvm.'))
    data = llvm.parse_assembly('\n'.join(lines),context=llvm.create_context())
    machine = llvm.Target.from_triple('i386-unknown-linux-gnu').create_target_machine()
    result = []
    for line in machine.emit_assembly(data).splitlines():
        if not line.strip():
            continue
        op, _, arg = line.strip().partition('\t')
        if op in ('.section','.text','.data','.bss','.file','.size','.type','.globl','.hidden','.ident'):
            continue
        if op.endswith(':'):
            result.append(op)
        elif op in ('.asciz','.ascii'):
            raw = ast.literal_eval('b'+arg)+(b'\0' if op=='.asciz' else b'')
            if raw:
                result.append('.hex '+raw.hex())
        elif op == '.p2align':
            result.append('.align '+str(1<<int(arg.split(',')[0])))
        elif op == '.zero' and ',' in arg:
            count,value = map(int,arg.split(','))
            result.append('.hex '+(bytes([value])*count).hex())
        elif op in ('.zero','.byte','.short','.long'):
            result.append(('.word' if op=='.long' else op)+' '+arg.replace(' ',''))
        else:
            raise ValueError('unsupported data layout '+line)
    return result


def lower(ir, optimize=True):
    module = llvm.parse_assembly(ir,context=llvm.create_context())
    module.verify()
    layout = llvm.create_target_data(module.data_layout)
    lines = ['.local '+x.name for x in [*module.functions,*module.global_variables]
             if x.linkage.name in ('internal','private')]
    for f in module.functions:
        if not f.is_declaration:
            try:
                lines += Function(f,module,layout,optimize).compile()
            except Exception as e:
                raise ValueError(f'{f.name}: {e}') from e
    lines += globals_asm(ir,module)
    return '\n'.join(lines)+'\n'


def compile_c(source, includes=(), defines=(), opt='z', save_ir=None):
    import ziglang
    cache = HERE.parents[4]/'work/zig'
    cache.mkdir(parents=True,exist_ok=True)
    env = dict(os.environ,ZIG_GLOBAL_CACHE_DIR=str(cache))
    with tempfile.NamedTemporaryFile(dir=cache,suffix='.ll',delete_on_close=False) as tmp:
        dest = tmp.name
        tmp.close()
        subprocess.run([Path(ziglang.__file__).parent/'zig.exe','cc','-target','x86-freestanding-none',
            '-std=gnu11','-g0','-fno-sanitize=all','-ffreestanding','-fno-vectorize','-fno-slp-vectorize',
            '-fno-stack-protector','-fno-unwind-tables','-fno-asynchronous-unwind-tables',
            '-Wno-unused-command-line-argument','-Wno-unknown-attributes','-U__i386__',
            '-D__ST20__=1','-D__ST20_C1__=1','-O'+opt,
            *['-I'+str(i) for i in includes],*['-D'+i for i in defines],
            '-emit-llvm','-S',source,'-o',dest],check=True,env=env)
        with open(dest,encoding='utf-8') as fp:
            ir = fp.read()
    if save_ir:
        save_ir.write_text(ir)
    return lower(ir,opt!='0')
