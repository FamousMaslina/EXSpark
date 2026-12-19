#ifndef EXS_EXPOSURE_H
#define EXS_EXPOSURE_H
#include "../fw-rc2-v3.0/abi.h"
char *decimal(char *,uint32_t);
uint32_t quotient(uint32_t,uint32_t);
int exposure_format(char *,const struct exs_snapshot *);
void exposure_show(const struct exs_api *,const struct exs_snapshot *,int);
void exposure_hide(const struct exs_api *);
void exposure_forget(void);
#endif
