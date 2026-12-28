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
enum { FEATURES, SCRIPTS, MISC, AF, WB_TAB, FILM_TAB };
enum { RAW_ROW, EXP_ROW, ISO_ROW, FLUSH_ROW, LUA_ROW, WB_ROW, RED_ROW, BLUE_ROW, AB_ROW, GM_ROW, PAPER_ROW, PRESET_ROW, RESET_WB_ROW, SPEED_ROW, MONITOR_ROW, HISTOGRAM_ROW, CONSOLE_ROW, ROW_END, HIGH_ROW=ROW_END };
static inline int tab_enabled(unsigned tab){
    return tab==SCRIPTS?scripts_available():tab==AF?!!af_available():tab==WB_TAB?rc2():tab==FILM_TAB?film_available():1;
}
static inline unsigned rows(void){
    if(UI.tab==FILM_TAB)return film_available()?FILMS.count+1:0;
    if(UI.tab==AF)return af_available()&&!hal_focus_fixed()?4+rc2():0;
    if(UI.tab==SCRIPTS)return UI.lua?UI.count:0;
    if(UI.tab==WB_TAB)return rc2()?SPEED_ROW-WB_ROW:0;
    return UI.tab==MISC?ROW_END-SPEED_ROW:LUA_ROW+1+scripts_available();
}
static inline unsigned row_id(unsigned i){
    if(UI.tab==FEATURES && i==(unsigned)LUA_ROW+scripts_available())return HIGH_ROW;
    return i+(UI.tab==WB_TAB?WB_ROW:UI.tab==MISC?SPEED_ROW:0);
}
