#include "ui.h"
int ex_register(ex_ui *ui,ex_panel panel){
    if(!ui || (!panel.menu && !panel.draw))return EX_INVALID;
    if(ui->count>=8)return EX_SPACE;
    unsigned i=ui->count++;
    while(i && ui->panels[i-1].layer>panel.layer){ui->panels[i]=ui->panels[i-1];i--;}
    ui->panels[i]=panel;
    return EX_OK;
}
int ex_panels(const ex_ui *ui,const ex_api *api,ex_surface *s){
    if(!ui || ui->count>8 || !s || !ex_supports(api,EX_GRAPHICS))return EX_INVALID;
    for(unsigned i=0;i<ui->count;i++){
        const ex_panel *p=ui->panels+i;
        if(!p->draw)continue;
        int e=p->draw(api,s,p->state);
        if(e)return e;
    }
    return EX_OK;
}
static const ex_menu *page(const ex_menu *m,const ex_cursor *c){
    if(!c || c->depth>=4)return 0;
    for(unsigned j=0;j<=c->depth;j++){
        unsigned i=c->selected[j];
        if(!m || !m->fields || m->count>16 || i>=m->count)return 0;
        if(j<c->depth)m=m->fields[i].child;
    }
    return m;
}
static int valid(const ex_field *f,unsigned n){
    return f->label && f->widget<=EX_BAR && (f->widget==EX_SUBMENU ||
        (f->key<n && f->minimum>=-9999 && f->maximum<=9999 && f->maximum>=f->minimum &&
         f->step>0 && f->step<=9999 && f->initial>=f->minimum && f->initial<=f->maximum));
}
int ex_select(const ex_menu *m,ex_cursor *c,int32_t *values,uint32_t n,enum ex_key k){
    m=page(m,c);
    if(!m || !values || (unsigned)k>EX_BACK)return EX_INVALID;
    uint8_t *selected=c->selected+c->depth;
    const ex_field *f=m->fields+*selected;
    if(!valid(f,n))return EX_INVALID;
    c->changed=0;
    if(k==EX_BACK){
        if(!c->confirm && c->depth)c->depth--;
        c->confirm=0;return EX_OK;
    }
    if(k==EX_UP || k==EX_DOWN){
        c->confirm=0;
        if(k==EX_UP && *selected)(*selected)--;
        if(k==EX_DOWN && (uint32_t)*selected+1<m->count)(*selected)++;
        return EX_OK;
    }
    if(f->widget==EX_SUBMENU){
        if(!f->child || c->depth==3)return EX_SPACE;
        if(k==EX_OK_KEY)c->selected[++c->depth]=0;
        return EX_OK;
    }
    if(f->widget==EX_BAR)return EX_UNSUPPORTED;
    int32_t old=values[f->key];
    if(old<f->minimum || old>f->maximum)return EX_INVALID;
    int32_t v=old;
    if(f->widget==EX_CONFIRM){
        if(k!=EX_OK_KEY){c->confirm=0;return EX_OK;}
        if(!c->confirm){c->confirm=1;return EX_PENDING;}
        c->confirm=0;v=f->maximum;
    }else if(f->widget==EX_SWITCH)v=old==f->minimum?f->maximum:f->minimum;
    else if(k!=EX_OK_KEY)v+=k==EX_LEFT?-f->step:f->step;
    if(v<f->minimum)v=f->minimum;
    if(v>f->maximum)v=f->maximum;
    values[f->key]=v;c->changed=v!=old;
    return EX_OK;
}
static void number(char *p,int v){
    if(v<0){*p++='-';v=-v;}
    unsigned any=0;
    const int places[]={1000,100,10,1};
    for(unsigned i=0;i<4;i++){
        char digit='0';
        while(v>=places[i]){v-=places[i];digit++;}
        if(digit!='0' || any || i==3){*p++=digit;any=1;}
    }
    *p=0;
}
int ex_menu_draw(const ex_menu *m,const ex_cursor *c,const int32_t *values,uint32_t n,const ex_api *api,ex_surface *s){
    m=page(m,c);
    if(!m || !values || !s || s->width<120 || !ex_supports(api,EX_GRAPHICS) || !api->draw)return EX_INVALID;
    for(unsigned i=0;i<m->count;i++){
        const ex_field *f=m->fields+i;
        if(!valid(f,n))return EX_INVALID;
        uint16_t color=i==c->selected[c->depth]?6:1;
        ex_draw_command d={.surface=s,.x=1,.y=i*10,.color=color,.text=f->label};
        int e=api->draw(EX_TEXT,&d,sizeof d);
        if(e)return e;
        d.x=s->width-42;d.x2=s->width-2;d.y2=d.y+7;
        unsigned op=EX_TEXT;
        char buf[7];
        int v=f->widget==EX_SUBMENU?0:values[f->key];
        if(f->widget!=EX_SUBMENU && (v<f->minimum || v>f->maximum))return EX_INVALID;
        if(f->widget==EX_SWITCH){op=EX_CHECKBOX;d.value=v!=f->minimum;d.x2=d.x+7;}
        else if(f->widget==EX_BAR || f->widget==EX_SLIDER){
            op=EX_PROGRESS;
            int units=(v-f->minimum)*100,span=f->maximum-f->minimum;
            while(span && units>=span){units-=span;d.value++;}
        }else if(f->widget==EX_LIST && f->labels)d.text=f->labels[v-f->minimum];
        else if(f->widget==EX_CONFIRM)d.text=c->confirm && i==c->selected[c->depth]?"YES?":"NO";
        else if(f->widget==EX_SUBMENU)d.text="OPEN";
        else {number(buf,v);d.text=buf;}
        e=api->draw(op,&d,sizeof d);
        if(e)return e;
    }
    return EX_OK;
}
