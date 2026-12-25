#ifndef EXS_APPLICATION_H
#define EXS_APPLICATION_H
#include "exsapi.h"
enum ex_phase { EX_STOPPED,EX_INITIALIZING,EX_RUNNING,EX_PAUSED,EX_STOPPING };
typedef struct {
    uint32_t phase,subscribed,busy,calls,consumed,limit,max_ticks;
    int32_t last_error;
} ex_session;
int ex_start(ex_session *,const ex_app *,const ex_api *);
int ex_send(ex_session *,const ex_app *,const ex_api *,const ex_event *);
int ex_stop(ex_session *,const ex_app *,const ex_api *);
#endif
