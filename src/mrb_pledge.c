/*
 * Copyright (c) 2026  gemmaro
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to
 * deal in the Software without restriction, including without limitation the
 * rights to use, copy, modify, merge, publish, distribute, sublicense, and/or
 * sell copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in
 * all copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
 * THE AUTHORS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
 * IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
 * CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
 */

/**
 * This implementation was inspired by the CRuby pledge gem.
 */

#include "mrb_pledge.h"
#include <errno.h>
#include <mruby.h>
#include <mruby/data.h>
#include <mruby/presym.h>
#include <mruby/value.h>
#include <unistd.h>

#define DONE mrb_gc_arena_restore(mrb, 0);

static struct RClass *ePledgeError, *ePledgeUnveilError;

/* mrbp_ prefix means "MRuBy Pledge" */

static mrb_value mrbp_pledge(mrb_state *mrb, mrb_value mod) {
  (void)mod;

  const char *prom = NULL, *execprom = NULL;
  mrb_get_args(mrb, "z!|z!", &prom, &execprom);

  char *promises = NULL;

  if (prom) {
    /*  stdio
     * 1234567
     *       ^-- null
     */
    const char *defaults = "stdio";
    size_t prom_len = strlen(prom);
    size_t def_len = strlen(defaults);
    int offset = prom_len ? prom_len + 1 /* sep */ : 0;
    promises = mrb_malloc(mrb, offset + def_len + 1 /* null */);
    if (!promises)
      mrb_raise(mrb, ePledgeError, "failed to allocate");
    for (size_t i = 0; i < prom_len; i++)
      promises[i] = prom[i];
    if (prom_len)
      promises[prom_len] = ' ';
    for (size_t i = 0; i < def_len; i++)
      promises[offset + i] = defaults[i];
    promises[offset + def_len] = '\0';
  }

  int result = pledge(promises, execprom);
  if (prom)
    mrb_free(mrb, promises);

  if (result != 0) {
    switch (errno) {
    case EFAULT:
      mrb_raise(mrb, ePledgeError,
                "invalid address for promises or execpromises");
    case EINVAL:
      mrb_raise(mrb, ePledgeError, "invalid promise in promises string");
    case EPERM:
      mrb_raise(mrb, ePledgeError, "attempt to increase permissions");
    default:
      mrb_raise(mrb, ePledgeError, "pledge error");
    }
  }
  return mrb_nil_value();
}

static mrb_value check_unveil(mrb_state *mrb, const char *path,
                              const char *perm) {
  if (unveil(path, perm) != 0) {
    switch (errno) {
    case E2BIG:
      mrb_raise(mrb, ePledgeUnveilError,
                "per-process limit for unveiled paths reached");
    case EFAULT:
      mrb_raise(mrb, ePledgeUnveilError,
                "invalid address for path or permission");
    case ENOENT:
      mrb_raise(mrb, ePledgeUnveilError,
                "directory in the path does not exist");
    case EINVAL:
      mrb_raise(mrb, ePledgeUnveilError, "invalid permissions value");
    case EPERM:
      mrb_raise(mrb, ePledgeUnveilError,
                "attempt to increase permissions, path not accessible, or "
                "unveil already locked");
    default:
      mrb_raise(mrb, ePledgeUnveilError, "unveil error");
    }
  }
  return mrb_nil_value();
}

static mrb_value mrbp_unveil(mrb_state *mrb, mrb_value mod) {
  (void)mod;

  const char *path, *perm;
  mrb_get_args(mrb, "zz", &path, &perm);

  return check_unveil(mrb, path, perm);
}

static mrb_value mrbp_finalize_unveil(mrb_state *mrb, mrb_value mod) {
  (void)mod;

  return check_unveil(mrb, NULL, NULL);
}

void mrb_mruby_pledge_gem_init(mrb_state *mrb) {
  struct RClass *mPledge = mrb_define_module_id(mrb, MRB_SYM(Pledge));
  mrb_define_module_function_id(mrb, mPledge, MRB_SYM(pledge), mrbp_pledge,
                                MRB_ARGS_REQ(1) | MRB_ARGS_OPT(1));
  mrb_define_private_method_id(mrb, mPledge, MRB_SYM(_unveil), mrbp_unveil,
                               MRB_ARGS_REQ(2));
  mrb_define_private_method_id(mrb, mPledge, MRB_SYM_B(_finalize_unveil),
                               mrbp_finalize_unveil, MRB_ARGS_NONE());

  ePledgeError = mrb_define_class_under_id(mrb, mPledge, MRB_SYM(Error),
                                           mrb->eStandardError_class);
  ePledgeUnveilError = mrb_define_class_under_id(
      mrb, mPledge, MRB_SYM(UnveilError), mrb->eStandardError_class);

  DONE;
}

void mrb_mruby_pledge_gem_final(mrb_state *mrb) {}
