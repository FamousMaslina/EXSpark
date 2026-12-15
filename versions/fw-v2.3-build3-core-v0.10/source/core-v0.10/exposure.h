#ifndef EXS_EXPOSURE_H
#define EXS_EXPOSURE_H
#include "../fw-v2.3-build3/abi.h"
int exposure_format(char *,const struct exs_snapshot *);
void exposure_show(const struct exs_api *,const struct exs_snapshot *,int);
void exposure_hide(const struct exs_api *);
void exposure_forget(void);
#endif
