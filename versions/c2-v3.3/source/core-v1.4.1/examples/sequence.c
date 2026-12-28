/* Compiled capability-gated examples. No C-2 shutter protocol is assumed.
 * The application owns the sequence and must supply a real completion
 * notification before advancing. A publication is not a completion. */
#include "sdk/application.h"
typedef struct { uint32_t armed,position,period_ms,deadline; ex_request shots[3]; } sequence;
static int interval(const ex_api *api,const ex_event *event,void *arg){
    sequence *s=arg;
    if(!s)return EX_INVALID;
    if(event->event==EX_CAPTURE_COMPLETE && s->armed){
        if(event->status!=EX_OK)return event->status;
        s->armed=0;s->position++;return EX_OK;
    }
    if(event->event==EX_STOP || event->event==EX_END){s->armed=0;return EX_OK;}
    if(event->event!=EX_TIMER && event->event!=EX_START)return EX_OK;
    uint32_t ms;
    int e=api->call(EX_TIME_MS,&ms,4);
    if(e)return e;
    if(event->event==EX_START){
        if(!s->period_ms || s->period_ms>0x7fffffffu)return EX_INVALID;
        s->deadline=ms+s->period_ms;
        return EX_OK;
    }
    if(s->armed || (int32_t)(ms-s->deadline)<0)return EX_OK;
    e=api->call(EX_TRIGGER,0,0);
    if(e==EX_PENDING || e==EX_OK){s->armed=1;s->deadline=ms+s->period_ms;}
    return e;
}
static int bracket(const ex_api *api,const ex_event *event,void *arg){
    sequence *s=arg;
    if(!s)return EX_INVALID;
    if(event->event==EX_CAPTURE_COMPLETE && s->armed){
        if(event->status!=EX_OK)return event->status;
        s->armed=0;s->position++;return EX_OK;
    }
    if(event->event==EX_START){s->position=s->armed=0;return EX_OK;}
    if(event->event==EX_END || event->event==EX_STOP){s->armed=0;return EX_OK;}
    if(event->event!=EX_TIMER || s->armed || s->position>=3)return EX_OK;
    int e=api->call(EX_SET_EXPOSURE,&s->shots[s->position],sizeof(ex_request));
    if(e)return e;
    e=api->call(EX_TRIGGER,0,0);
    if(e==EX_OK || e==EX_PENDING)s->armed=1;
    return e;
}
int sequence_event(const ex_api *api,unsigned kind,ex_session *session,void *state,const ex_event *event){
    ex_app app={.bytes=sizeof(ex_app),.api=EXSAPI_VERSION,.version=1,
        .requires=EX_BIT(EX_SHUTTER)|(kind?EX_BIT(EX_REQUEST):EX_BIT(EX_MS)),
        .name=kind?"Exposure bracket":"Intervalometer",.author="EXSpark",
        .handler=kind?bracket:interval,.state=state};
    if(!session)return EX_INVALID;
    if(event && event->event==EX_STOP)return ex_stop(session,&app,api);
    if(event)return ex_send(session,&app,api,event);
    session->subscribed=EX_BIT(EX_TIMER)|EX_BIT(EX_CAPTURE_COMPLETE);
    return ex_start(session,&app,api);
}
