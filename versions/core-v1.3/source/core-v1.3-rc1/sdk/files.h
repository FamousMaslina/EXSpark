#ifndef EXS_FILES_H
#define EXS_FILES_H
#include "exsapi.h"
/* Directory handles use the verified SCRIPTS catalogue. Each stream has
 * its own caller-owned state. Poll the same handle until the read finishes. */
enum { EX_FS_LIST=128,EX_FS_STAT,EX_FS_READ,EX_FS_TELL,EX_FS_SEEK,EX_FS_CLOSE,
       EX_FS_LOG_APPEND,EX_FS_LOG_READ,EX_FS_LOG_COMMIT,EX_FS_VOLUME,
       EX_FS_MKDIR,EX_FS_REMOVE,EX_FS_RENAME,EX_FS_WRITE };
typedef struct {
    uint32_t index,position,size,requested,actual,tag;
    char name[13];
    uint8_t *buffer;
} ex_file;
typedef struct { uint32_t sectors,sector_bytes,cluster_sectors,type; } ex_volume;
#endif
