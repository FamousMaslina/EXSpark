#pragma once
#define FIRST_ROW 72u
#define PANEL_ROWS 64u
#define WORDS 230u
#define MENU_TOP 20u
#define MENU_END 220u
#define RENDER_ROWS 16u
#define BLACK 2u
#define WHITE 1u
#define GRAY 6u


/* Preserve the fixed two-tab cache indices and the app bank's MISC id. */
enum { FEATURES, SCRIPTS, MISC, AF };
enum { RAW_ROW, EXP_ROW, ISO_ROW, FLUSH_ROW, LUA_ROW, SPEED_ROW, MONITOR_ROW, HISTOGRAM_ROW, CONSOLE_ROW, ROW_END };
static inline unsigned rows(void){
    if(UI.tab==AF)return af_available()&&!BYTE(0x17dd8a8)?4:0;
    if(UI.tab==SCRIPTS)return UI.lua?UI.count:0;
    return UI.tab==MISC?ROW_END-SPEED_ROW:SPEED_ROW;
}
