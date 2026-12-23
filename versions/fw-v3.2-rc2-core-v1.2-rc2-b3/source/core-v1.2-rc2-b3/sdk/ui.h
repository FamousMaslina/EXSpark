#ifndef EXS_UI_H
#define EXS_UI_H
#include "screen.h"
enum ex_widget { EX_SWITCH,EX_NUMBER,EX_SLIDER,EX_LIST,EX_CONFIRM,EX_SUBMENU,EX_BAR };
enum ex_key { EX_UP,EX_DOWN,EX_LEFT,EX_RIGHT,EX_OK_KEY,EX_BACK };
typedef struct ex_menu ex_menu;
typedef struct {
    const char *label;
    uint32_t key,widget;
    int32_t minimum,maximum,step,initial;
    const char *const *labels;
    const ex_menu *child;
} ex_field;
struct ex_menu { const char *title; const ex_field *fields; uint32_t count; };
/* No bank-local pointers in cursor state. Recreate the registry on entry. */
typedef struct { uint8_t depth,selected[4],confirm,changed; } ex_cursor;
typedef int (*ex_osd)(const ex_api *,ex_surface *,void *);
typedef struct { const ex_menu *menu; ex_osd draw; void *state; uint32_t layer; } ex_panel;
typedef struct { ex_panel panels[8]; uint32_t count; } ex_ui;
int ex_register(ex_ui *,ex_panel);
int ex_panels(const ex_ui *,const ex_api *,ex_surface *);
int ex_select(const ex_menu *,ex_cursor *,int32_t *,uint32_t,enum ex_key);
int ex_menu_draw(const ex_menu *,const ex_cursor *,const int32_t *,uint32_t,const ex_api *,ex_surface *);
#endif
