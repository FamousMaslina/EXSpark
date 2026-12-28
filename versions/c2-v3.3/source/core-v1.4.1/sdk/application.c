#include "application.h"
static int dispatch(ex_session *s,const ex_app *app,const ex_api *api,const ex_event *event){
    uint32_t before=0,after=0;
    if(s->busy)return EX_BUSY;
    s->busy=1;
    int timed=ex_supports(api,EX_TICKS) && api->call && !api->call(EX_GET_TICK,&before,4);
    int status=app->handler(api,event,app->state);
    if(timed && !api->call(EX_GET_TICK,&after,4)){
        uint32_t elapsed=after-before;
        if(elapsed>s->max_ticks)s->max_ticks=elapsed;
        if(s->limit && elapsed>s->limit && status==EX_OK)status=EX_BUDGET;
    }
    s->calls++;s->busy=0;
    if(status<0)s->last_error=status;
    return status;
}
int ex_send(ex_session *s,const ex_app *app,const ex_api *api,const ex_event *event){
    if(!s || !event || event->event>EX_END)return EX_INVALID;
    int e=ex_compatible(api,app);
    if(e)return e;
    unsigned kind=event->event;
    if(kind==EX_RESUME){
        if(s->phase!=EX_PAUSED)return EX_BUSY;
    }else if(s->phase!=EX_RUNNING)return EX_BUSY;
    if(kind!=EX_PAUSE && kind!=EX_RESUME && !(s->subscribed&EX_BIT(kind)))return EX_UNSUPPORTED;
    e=dispatch(s,app,api,event);
    if(e==EX_OK && (kind==EX_PAUSE || kind==EX_RESUME))s->phase=kind==EX_PAUSE?EX_PAUSED:EX_RUNNING;
    if(e==EX_BUDGET)s->phase=EX_PAUSED;
    return e;
}
int ex_stop(ex_session *s,const ex_app *app,const ex_api *api){
    if(!s || s->busy || s->phase==EX_STOPPED)return EX_BUSY;
    int e=ex_compatible(api,app);
    if(e)return e;
    s->phase=EX_STOPPING;
    ex_event event={.event=EX_STOP};
    e=dispatch(s,app,api,&event);
    event.event=EX_END;
    int cleanup=dispatch(s,app,api,&event);
    s->phase=EX_STOPPED;s->subscribed=0;
    return e?e:cleanup;
}
int ex_start(ex_session *s,const ex_app *app,const ex_api *api){
    if(!s || s->busy || s->phase!=EX_STOPPED)return EX_BUSY;
    int e=ex_compatible(api,app);
    if(e)return e;
    if(app->budget){
        if(!api->memory)return EX_UNSUPPORTED;
        ex_alloc limit={.size=app->budget};
        e=api->memory(EX_LIMIT,&limit);
        if(e)return e;
    }
    s->phase=EX_INITIALIZING;
    ex_event event={.event=EX_INIT};
    e=dispatch(s,app,api,&event);
    if(e==EX_OK){event.event=EX_START;e=dispatch(s,app,api,&event);}
    if(e!=EX_OK){ex_stop(s,app,api);return e;}
    s->phase=EX_RUNNING;
    return EX_OK;
}
const char *ex_error_string(int code){
    switch(code){
    case EX_OK:return "OK";
    case EX_PENDING:return "Pending";
    case EX_UNSUPPORTED:return "Unsupported";
    case EX_INVALID:return "Invalid argument";
    case EX_BUSY:return "Busy";
    case EX_SPACE:return "No space";
    case EX_IO:return "Card I/O failed";
    case EX_VERSION:return "Incompatible version";
    case EX_STALE:return "Expired handle";
    case EX_CORRUPT:return "Integrity fault";
    case EX_CANCEL:return "Cancelled";
    case EX_BUDGET:return "Callback over budget";
    default:return "Unknown status";
    }
}
