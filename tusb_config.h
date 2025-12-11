#ifndef TUSB_CONFIG_H
#define TUSB_CONFIG_H

#include "stdint.h"
#include "config.h"

#define CFG_TUSB_RHPORT0_MODE   OPT_MODE_DEVICE

// For now: always exactly one CDC port
#undef  CFG_TUD_CDC
#define CFG_TUD_CDC             1

#define CFG_TUD_CDC_RX_BUFSIZE  64
#define CFG_TUD_CDC_TX_BUFSIZE  64

// Make sure other device classes are off
#define CFG_TUD_MSC             0
#define CFG_TUD_HID             0
#define CFG_TUD_VENDOR          0

#endif
