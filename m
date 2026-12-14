Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27155606A31D
	for <b43-dev@archiver.kernel.org>; Mon, 14 Dec 2026 02:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O0auQDhQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIs/L9Nq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=91X8xwu25V4N4S3XmBF4IBzX0OnbEIulHTryPMlqLqA=; b=O0auQDhQovspRzEsF7EFywUQdE
	Nr1ChbS0hB3sDZHl3wd3/3YDTpGyVckrihkdlWNCBnbXfsTwIhR8Fk3S8Aq3QQ3bkWyKDeqi+w+iK
	y+wqMpPqcEeUYFH7yZ9Qfz4FzvtWjiW/gq9KD0fA6VlVd36eHy8G+38DVq/IcH84dVx1NSHDrE7AF
	k7zct4ShxT4N/WqFyBqW74zACp3RAjl8RcCSErDwY1C51HBhQXa6ilrcT343wD5hClTiQMLS3c7Td
	0CraLy2fKDuz94JqrbaDLd2P9QCPoIWyvnqE4NI0ZAIB0pNg3H7+stAcx9z6y2IaPWn8CPqgdif6u
	XdgCOVFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvta-000000062qN-1C69;
	Mon, 14 Dec 2026 02:34:34 +0000
Received: from mail-oi1-x234.google.com ([2607:f8b0:4864:20::234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvtS-000000062pk-039S
	for b43-dev@lists.infradead.org;
	Mon, 14 Dec 2026 02:34:28 +0000
Received: by mail-oi1-x234.google.com with SMTP id 5614622812f47-4af173320f9so1682825b6e.2
        for <b43-dev@lists.infradead.org>; Sun, 13 Dec 2026 18:34:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797215665; cv=none;
        d=google.com; s=arc-20260327;
        b=Wrrbi+3YEgEvSrg7TCL6+kRepXP+By4Q2eCj87c/TOntMhnT2mBOZbu24Nkzm1yHU/
         7otCA79Hn1JqpgH0tV4ChUBGVPp6DeevQy1qDOKZCQmLuUO1gNE/btKiMdZoRf3aKjIL
         oGMRIjTfs7lbSoB/lD+8jJaNJRoymBCwXgqwMjIi1ghFelyo6tuKqFOmddn+wHVJ2cRA
         abQMQTfHgmBBMKxiaBtzSP7oNzW5Ovm9f6XAGeJvPW3TGBFUJQTQU3wTWhYF1Sf+xDfA
         xggG0Pmhzpcs9o/rYw057IiwYiiI1m5822uRr5ykI5VK7Ehb6TYZO7wf2x6BbKETn5TG
         yZeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ybrc6H/tB90961xGuqj2RCoc0HdXxfZ8geQ62w5LKIE=;
        fh=gqrK/W/EPbAF9klHl4E0T2qAvnPn9EEzO89eGrVH9F0=;
        b=TO/BeWHiO1s1vyAqSGAnfEf7T+xvCOhUuIMG8KKAsHa0q2SzKi6Y2NEkHyuMxwUaTj
         1RuH23i/9qDtVXoGh27XKPHAfw5SiKX7LWj1Vhh2MYcZAGcAiUpD8SRNwPGChkywuL7O
         t7ukw/u5rF2dz3BDPnCWXY6qJ1T6s7wuUDfuyMIC2ek+N+eUQajBgODAyJKuakleP3bb
         ZB0ivOpxu2KsDpnyZTzA0+/e6SOa3AW2Va2uNM7A+pQMjEv9vHK200/srSm4uCKa29us
         +3Zn1LH5NaD7fGye+vre+ZB5fwoherzcDtjNzzvcVW61B1i0dRq53vsiN562tGrlewpA
         IcXg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215665; x=1797820465; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ybrc6H/tB90961xGuqj2RCoc0HdXxfZ8geQ62w5LKIE=;
        b=kIs/L9NqIgfp8ObDZJedogR3sIK+fE8nQvjMScbWHt6hVxUqZhcaD2NwEKWzCXnX7W
         J8q4G0kQVpsl68wD9+ulAF4z8OWIalSbsFFVlfYRkEyU0D1B5ANMqU8Bz4y/nu+tC0wL
         3xuQClaf4EnQRhSGniSz6MNn+No8yZkamc3wYkxi1ipRPO6MlbLwEnUDeBVJURZ/94dZ
         NsG7O/lNi53vfpYfnZUlWLwWMibGycDg3bBSateW9sCCDTM7faHpkLiwz+1pTAPAmOmN
         lVeTqk3adn3+1wof+UBsVU4Ou9sVsWUyZsAinSob4V5vgICvEfp04ThK+OfYRrW2b7ej
         CXXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215665; x=1797820465;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ybrc6H/tB90961xGuqj2RCoc0HdXxfZ8geQ62w5LKIE=;
        b=X4oXnb1npm8ufGVVwiXms3KuhFiB8PWIPWyZzLY4GLIemX9wkdBrL1uImlKUBwus7J
         YsQqvWoXa4fGraju1IUnuVMl4nCPEn0N9Detkm/MhxVH/7UUL+j8G09vw0HEZ8ukLK/O
         iTpZFB/QLmlchCHOJk/0S2PtG0KIt22NBSuGmTO504AddWXKgVOZqioDzfVfO3yCXcL+
         TSpsc85nVIu4Ibvtby4tq/fKRW56+Q0oq/TJczREdMvw12pLnVlr25fc9JV7k6wGzpZc
         f/6qsel/s7FpdBhOeGlLh786j3q7P5x0jNQbKk+1TRaRVTFD4tZw5usj4yPgKVLb+G+E
         iKGw==
X-Forwarded-Encrypted: i=1; AL+hErHZs6aiMzePXjYPNa1b3blg1r0JuiCaKZZRD994SHC50u2wPp7IfXJ63HABFncTAcY6Y4NXukUQ@lists.infradead.org
X-Gm-Message-State: APuU4Z/ekpv3y/uLsp2tzxEjgqXVvazFUcWk963+J7arNDeE0J5rGFGm
	TYxj02Zj4EMgLI8gtqPkUv7oB9pnFOxwNe2/bTgHtwRN7H25pOKGnS7yQPaRKWLyeWoL8N+lmUk
	2QwCpChHP73mxBDUwuvZZQrfNpN7MHxE=
X-Gm-Gg: AZFdTZexrgq05hUOXJ9Xaalvy8A4fbBZyV4TyAWH0C/MI5wvXt+IYOA+DZGEaaic40C
	trfWiabhzqzc9upIIaXtdSDdRWm8ObENEPU7sEOGDcFEUM982VeiObJSNHoP9jbZskh074A7GJl
	w/gRESalvZMiI8Qjhof8o/zRx/ZU8iXMOTZYv88+muZuz5XeDiLRLnJAslJ5KPnbrTAYVps3YJc
	sPb3+9zzZ3eKeeEi0Yoo33he4a9BN7Qp/F/+rbk0EIBpYZapsN7jH2OS/jfLmG0GNZYamvUSCsg
	t5xQV9xHzJF5tYALCNYPMzRos+0hzdlYyE/V1QOp1JtBPfx7OyGoAMTfeduzzN7ctQjYsFlWTr7
	OUV8kiECZxxVtL4czjrWwcwaWC0V7g2k7hRSzSbhhFvehdCMFPmMdDfmOPM7jdLmo3zocf1Qzr8
	w18F+h571FfHDwdDxjQfpEGOHyILCqQ10atfMXRwJraOmNBVd58oY=
X-Received: by 2002:a05:6808:c23b:b0:56a:cf0b:a5fb with SMTP id
 5614622812f47-57fedc256e0mr6130355b6e.36.1797215664847; Sun, 13 Dec 2026
 18:34:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261109-bcma-ac-rev1-v4-0-de1262c18b54@mythread.it> <20261109-bcma-ac-rev1-v4-2-de1262c18b54@mythread.it>
In-Reply-To: <20261109-bcma-ac-rev1-v4-2-de1262c18b54@mythread.it>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 13 Dec 2026 18:33:48 -0800
X-Gm-Features: Aa3M54qk7Zxl4Ic-06Eh-RUW3XdgsGVazefCgFdlbRLCfYcofIZieGlITecHhvM
Message-ID: <CABOQOSXH9+x5ut_9JEfAeKPukxDefC_vCH1kSyex8KNW-Q3coA@mail.gmail.com>
Subject: Re: [PATCH wireless-next v4 02/10] bcma: pmu: init PLL and resources
 on BCM4352/BCM4360
To: Alessio Ferri <alessio.ferri@mythread.it>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_183426_071515_3B4AB6CD 
X-CRM114-Status: GOOD (  29.64  )
X-Spam-Score: -1.9 (-)
X-BeenThere: b43-dev@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: b43/b43legacy Linux driver discussions <b43-dev.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/b43-dev/>
List-Post: <mailto:b43-dev@lists.infradead.org>
List-Help: <mailto:b43-dev-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/b43-dev>,
 <mailto:b43-dev-request@lists.infradead.org?subject=subscribe>
Cc: vit9696 <vit9696@protonmail.com>, ville+git@takio.fi, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org, egc112@msn.com, b43-dev@lists.infradead.org, Michael Buesch <m@bues.ch>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "b43-dev" <b43-dev-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sun, 13 Dec 2026 at 16:09, Alessio Ferri <alessio.ferri@mythread.it> wrote:
>
> Program the PMU as Broadcom's driver does (hndpmu.c):
>
> - on chip rev 3 and later, set the BBPLL to a 960.0098 MHz fractional
>   VCO from the 40 MHz crystal, unless the backplane runs on HT already;
> - set the resource up/down times and, on rev 4 and later, a min
>   resource mask of 0x103;
> - with chipstatus RSRC_INIT_MODE0 clear, program PLL controls 6 and 14,
>   and on rev 4 and later 7 and 15 with REFCLK enabled in chipcontrol 1;
>   on rev 3 and later, set max_res_mask to 0x1ff.
>
> Signed-off-by: Alessio Ferri <alessio.ferri@mythread.it>
> ---
>  drivers/bcma/driver_chipcommon_pmu.c        | 81 +++++++++++++++++++++++++++++
>  include/linux/bcma/bcma_driver_chipcommon.h | 14 +++++
>  2 files changed, 95 insertions(+)
>
> diff --git a/drivers/bcma/driver_chipcommon_pmu.c b/drivers/bcma/driver_chipcommon_pmu.c
> index 263ef6fa1..7a226fcd2 100644
> --- a/drivers/bcma/driver_chipcommon_pmu.c
> +++ b/drivers/bcma/driver_chipcommon_pmu.c
> @@ -11,6 +11,7 @@
>
>  #include "bcma_private.h"
>  #include <linux/export.h>
> +#include <linux/math64.h>
>  #include <linux/bcma/bcma.h>
>
>  u32 bcma_chipco_pll_read(struct bcma_drv_cc *cc, u32 offset)
> @@ -145,6 +146,78 @@ static void bcma_pmu2_pll_init0(struct bcma_drv_cc *cc, u32 xtalfreq)
>         /* TODO: Do we need to update OTP? */
>  }
>
> +static void bcma_pmu_4360_pll_init(struct bcma_drv_cc *cc)
> +{
> +       struct bcma_bus *bus = cc->core->bus;
> +       const u32 xtal_hz = 40000000, vco_hz = 960009800;
> +       u32 ctl2;
> +
> +       if (bus->chipinfo.rev < 3)
> +               return;
Add a comment here to indicate if it is either unknown what to do for
rev < 3, or not required before rev < 3. Similarly for other rev
checks.
> +       /* The backplane may be running from the BBPLL. */
> +       if (bcma_cc_read32(cc, BCMA_CLKCTLST) & BCMA_CLKCTLST_HAVEHT)
> +               return;
> +       if (bcma_pmu_get_alp_clock(cc) != xtal_hz) {
Why not do xtal_hz = bcma_pmu_get_alp_clock? Will non 40 MHz crystal
require other register changes?
> +               bcma_warn(bus, "No 40 MHz crystal, BBPLL left as is\n");
> +               return;
> +       }
> +
> +       ctl2 = (vco_hz / xtal_hz) << BCMA_CC_PMU4360_NDIV_INT_SHIFT |
> +              BCMA_CC_PMU4360_NDIV_MODE_FRAC << BCMA_CC_PMU4360_NDIV_MODE_SHIFT |
> +              1 << BCMA_CC_PMU4360_P1DIV_SHIFT;
> +       bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL2, ctl2);
> +       bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL3,
> +                             div_u64((u64)(vco_hz % xtal_hz) << 24, xtal_hz));
> +       bcma_pmu_set32(cc, BCMA_CC_PMU_CTL, BCMA_CC_PMU_CTL_PLL_UPD);
> +}
> +
> +/* Up/down times of resources 0-8 on chip rev 4 and later */
> +static const u32 bcma_pmu_4360b1_res_updown[] = {
> +       0x00000001, 0x00000001, 0x00000001, 0x00000001, 0x00860002,
> +       0x00000000, 0x00020001, 0x00080001, 0x00000000,
> +};
> +
> +static void bcma_pmu_4360_resources_init(struct bcma_drv_cc *cc,
> +                                        u32 *min_msk, u32 *max_msk)
> +{
> +       u8 rev = cc->core->bus->chipinfo.rev;
> +       bool init_mode0 = cc->status & BCMA_CC_CHIPST_4360_RSRC_INIT_MODE0;
> +       unsigned int i;
> +
> +       if (rev < 4) {
> +               bcma_pmu_write32(cc, BCMA_CC_PMU_RES_TABSEL, 6);
> +               bcma_pmu_write32(cc, BCMA_CC_PMU_RES_UPDNTM, 0x00200001);
bcma_pmu_4360b1_res_updown[6] will be clearer showing that it does not
diverge from the table.
> +       } else {
> +               for (i = 0; i < ARRAY_SIZE(bcma_pmu_4360b1_res_updown); i++) {
> +                       bcma_pmu_write32(cc, BCMA_CC_PMU_RES_TABSEL, i);
> +                       bcma_pmu_write32(cc, BCMA_CC_PMU_RES_UPDNTM,
> +                                        bcma_pmu_4360b1_res_updown[i]);
> +               }
> +               *min_msk = 0x103;
> +               /* The max mask must cover the min mask before it is written. */
If you can test if swapping the write order of max/min mask in
bcma_pmu_resources_init still works. Could be cleaner that way.
> +               bcma_pmu_set32(cc, BCMA_CC_PMU_MAXRES_MSK, *min_msk);
> +       }
> +
> +       if (init_mode0)
> +               return;
> +
> +       if (rev < 4) {
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL6, 0x09048562);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL14, 0x09048562);
> +       } else {
> +               bcma_chipco_chipctl_maskset(cc, 1, ~0,
> +                                           BCMA_CHIPCTL1_4360_REFCLK_EN);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL6, 0x080004e2);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL7, 0xe);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL14, 0x080004e2);
> +               bcma_chipco_pll_write(cc, BCMA_CC_PMU_PLL_CTL15, 0xe);
> +       }
> +       bcma_pmu_set32(cc, BCMA_CC_PMU_CTL, BCMA_CC_PMU_CTL_PLL_UPD);
> +
> +       if (rev >= 3)
> +               *max_msk = 0x1ff;
> +}
> +
>  static void bcma_pmu_pll_init(struct bcma_drv_cc *cc)
>  {
>         struct bcma_bus *bus = cc->core->bus;
> @@ -156,6 +229,10 @@ static void bcma_pmu_pll_init(struct bcma_drv_cc *cc)
>                         xtalfreq = 20000;
>                 bcma_pmu2_pll_init0(cc, xtalfreq);
>                 break;
> +       case BCMA_CHIP_ID_BCM4352:
> +       case BCMA_CHIP_ID_BCM4360:
> +               bcma_pmu_4360_pll_init(cc);
> +               break;
>         }
>  }
>
> @@ -188,6 +265,10 @@ static void bcma_pmu_resources_init(struct bcma_drv_cc *cc)
>                           BCMA_RES_4314_WL_CORE_READY;
>                 max_msk = 0x3FFFFFFF;
>                 break;
> +       case BCMA_CHIP_ID_BCM4352:
> +       case BCMA_CHIP_ID_BCM4360:
> +               bcma_pmu_4360_resources_init(cc, &min_msk, &max_msk);
> +               break;
>         default:
>                 bcma_debug(bus, "PMU resource config unknown or not needed for device 0x%04X\n",
>                            bus->chipinfo.id);
> diff --git a/include/linux/bcma/bcma_driver_chipcommon.h b/include/linux/bcma/bcma_driver_chipcommon.h
> index 0cb6638b5..525155658 100644
> --- a/include/linux/bcma/bcma_driver_chipcommon.h
> +++ b/include/linux/bcma/bcma_driver_chipcommon.h
> @@ -107,6 +107,7 @@
>  #define  BCMA_CC_CHIPST_4706_PCIE1_DISABLE     BIT(5) /* PCIE1 enable strap pin */
>  #define  BCMA_CC_CHIPST_5357_NAND_BOOT         BIT(4) /* NAND boot, valid for CC rev 38 and/or BCM5357 */
>  #define  BCMA_CC_CHIPST_4360_XTAL_40MZ         0x00000001
> +#define  BCMA_CC_CHIPST_4360_RSRC_INIT_MODE0   0x00000020
>  #define BCMA_CC_JCMD                   0x0030          /* Rev >= 10 only */
>  #define  BCMA_CC_JCMD_START            0x80000000
>  #define  BCMA_CC_JCMD_BUSY             0x80000000
> @@ -500,6 +501,16 @@
>  #define BCMA_CC_PMU_PLL_CTL3           3
>  #define BCMA_CC_PMU_PLL_CTL4           4
>  #define BCMA_CC_PMU_PLL_CTL5           5
> +#define BCMA_CC_PMU_PLL_CTL6           6
> +#define BCMA_CC_PMU_PLL_CTL7           7
> +#define BCMA_CC_PMU_PLL_CTL14          14
> +#define BCMA_CC_PMU_PLL_CTL15          15
> +
> +/* BCM4360 PLL control 2 */
> +#define BCMA_CC_PMU4360_P1DIV_SHIFT            0
> +#define BCMA_CC_PMU4360_NDIV_MODE_SHIFT                4
> +#define  BCMA_CC_PMU4360_NDIV_MODE_FRAC                3
> +#define BCMA_CC_PMU4360_NDIV_INT_SHIFT         7
Consider using GENMASK/FIELD_PREP
>
>  #define BCMA_CC_PMU1_PLL0_PC0_P1DIV_MASK       0x00f00000
>  #define BCMA_CC_PMU1_PLL0_PC0_P1DIV_SHIFT      20
> @@ -527,6 +538,9 @@
>  #define BCMA_CHIPCTL_4331_BT_SHD0_ON_GPIO4     BIT(16) /* enable bt_shd0 at gpio4 */
>  #define BCMA_CHIPCTL_4331_BT_SHD1_ON_GPIO5     BIT(17) /* enable bt_shd1 at gpio5 */
>
> +/* BCM4360 ChipControl 1 */
> +#define BCMA_CHIPCTL1_4360_REFCLK_EN           BIT(11)
> +
>  /* 43224 chip-specific ChipControl register bits */
>  #define BCMA_CCTRL_43224_GPIO_TOGGLE           0x8000          /* gpio[3:0] pins as btcoex or s/w gpio */
>  #define BCMA_CCTRL_43224A0_12MA_LED_DRIVE      0x00F000F0      /* 12 mA drive strength */
>
> --
> 2.34.1
>
>

Best regards,
Jie Feng

_______________________________________________
b43-dev mailing list
b43-dev@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/b43-dev
