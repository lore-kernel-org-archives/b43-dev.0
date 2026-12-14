Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AEB606A330
	for <b43-dev@archiver.kernel.org>; Mon, 14 Dec 2026 03:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ZqnVfGh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ox8xdjW4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TFes8CpGK7HG57Ps8sc/fKHQMi3VUJUGwCmKp69kaKY=; b=4ZqnVfGhRKgIGH/2OdGDRa66EV
	xatbli0BA4GeCqVMw3/8Vc0upngnO9OXnLuXgcct0Mpo5vQkMiVIXpuwhVIp7usmv19n5H1ouae5x
	bIigDF/HUKftiLE2NVLiplO4YSX29E8ylD2Gu5W6t2Xt8Aua9Bro4ubDC93+Tue1vISPGgJSPnvsD
	+S0qwjrlzufg8TYRvRQn/I9SRMKfm947MMrxWyoYXsD7W+jGeyZGaIbzPqk5qscU23p1toRTcsxOb
	kFtE8IdY0u3ofQPtL9x+APUiScB5SXzV3NFpVx2N2lIyp2PD21Ta7i73S95C6ulDcTyFbFXtvaH65
	4Hn2gXOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwgX-000000067FQ-1Kuc;
	Mon, 14 Dec 2026 03:25:09 +0000
Received: from mail-oa1-x2c.google.com ([2001:4860:4864:20::2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwgU-000000067Es-2tlf
	for b43-dev@lists.infradead.org;
	Mon, 14 Dec 2026 03:25:07 +0000
Received: by mail-oa1-x2c.google.com with SMTP id 586e51a60fabf-48e9476e26aso1017660fac.3
        for <b43-dev@lists.infradead.org>; Sun, 13 Dec 2026 19:25:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797218705; cv=none;
        d=google.com; s=arc-20260327;
        b=o4i4EOct6P4Wp8amCCV1+MTnTERhdiBiMotUBTcPK1Z7GmzngldNjCZJQsJiEKqL53
         KbWw+CaUlLJW1LxYsQlcTPsagjYCFkmidBQOdDJzYjhdiKD6xNiW2l6LK80cc/YmSSp5
         87CUZzth7cr5XpINDaHiRIR57wOuN3ohDYIgqkA1mn8llfxxjQ2sPTJ0KD7tX4zl6rZn
         nb1Y4DXcmj4viMYJFpfXCELaxO9fB8U5D/BEotUkVT8qZQL/wDIrNDHEBy9qV3uKd6Zp
         liKjRJq00G7qTR56VD7eigyIpwUly46OZUTmHnG8s6Tc6cVxs5P+jW2slk6/Y8cWkZoK
         J0mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/2UCTjOBEngIFcnjq6iDrrOvXcx0gMd4Qz/PR7POWWc=;
        fh=tNEzKrNQPPIVV6bAYOfn6OCrRW4kWk9ZjDsOkvOSVtY=;
        b=pWjAjiZkFZWkZeojpqCnGqnjS23Ftru0bDgxoAnn0yu0Ov6YH6vhRO3f9WnIy42NUB
         Slo+Z4keS4/dIkfKwVaduvGL4Vb6wMVljkefFfivennSUJf2LDAJhRmQ+F8utlTpW2pP
         gmdN58p3eSyuLeImK0tyum7NNM5mR8DGSujhozhKYyL+1mHDzdcLmyF8exFOhEGRz+By
         HcsYMKSL370FGb2sGCzp44gEz0Y51Nxi/iSNFc25C4+9tsbDrxzBr9guhJAnhwxmFPp/
         6Th/+DkgRLBxolXTg+2kOVsk25B6fa+NkdmB01wV6N4AAn2brNVASuyM4I6LyOiY1dJH
         7kmw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218705; x=1797823505; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2UCTjOBEngIFcnjq6iDrrOvXcx0gMd4Qz/PR7POWWc=;
        b=Ox8xdjW4gyndCK/qNCkgJlUO6uFjlLQmEALUy6NdCxUX8L3ZKui6kaJBrLtPxbuOn7
         iz60B0YSExm2yutn2IHKcpeZBmpUxBIRev5MWKr7Mrt4JVnu+JSS9nDJ9OvAzsUdgYXI
         uSEA/rUSMW1YekK1B5Bmbemz8m/Bd1rVi7CchnWeN6FFZvsLUUc6Tdmfvl4X4hh9QmzS
         yWP/il00SETUrNF4WeWOM4bSDWyTpYkBPT1V+8GWm57eXSYT7ZMTIPcdFikE1gclp7PD
         mDpH1RqQ8atUixN9P//UhB/np1hQIU9OfH3PWNMXJGmC+DuUOJHfx9iNhd2vZAbmvzOf
         MMfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218705; x=1797823505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/2UCTjOBEngIFcnjq6iDrrOvXcx0gMd4Qz/PR7POWWc=;
        b=GAA0+px7FSuY+GynX6AKEhyHQHl5g75kdCClj80dEr+wNQtwQE3bu/RBzA2kACIPEe
         uiWfu7wUeAPkarCL6/SrD6laqZVzW/Nd1MregTu187P/iyi4O9tQludYalxdHDXgebEA
         m6B5JLub5NAaJ1uu/fg0cc4rkf490UOvrQsC7ZhZyx7RXUgWbflrzBlBN6XG+y8Z2t7t
         9pU02aWksgYKAWnzGd4/ISRumKp9v2CLIgKTjD7tgMvO6p5ndp36pOhR/OyszUuEjC0O
         3g65z1iEYkf328rbYAC7RSUxu1U3jQUg/HrN/go82OGPFRjXejVoPI0or7n10d/30SWz
         9L8w==
X-Forwarded-Encrypted: i=1; AL+hErHuAciHxeDbsiBliDAX4fhZ47mZ8xDiqh5AcTQJLaBcUtPQrTYOkYeZdMeocY1CH8Cmcyl0ueKs@lists.infradead.org
X-Gm-Message-State: APuU4Z/ouIT870egTXPKVB8srcoi+yd9TNrODpMmLiMTY8bxCPzNp+MN
	h8JP9YBPJyAeJyKZtmMRaxYYWCXas4Jw0wDkGjauzlmYPLQQce5Sal7WWSf+m7n8DszkRh1fpeB
	/X/eL/QCJuwGKjfs9VtTLXw9B2XxoZik=
X-Gm-Gg: AZFdTZfYOHM5ySw06YAYFc6Uo/cIdK/qibNOZ7t3WBBWiEJhpEMVxTzulJk4WuUeHHN
	wfMOpPE02kmRJ/pgvkf8glm1TNNVXXtCxfP8+7jGyal5Rl7aSjvViOz1V0IJUhpu7RkdIDTLhE3
	lw+3yTKoHQsasZTF29V2KmjHxh6lSq5yQkBx15COKksmN4uDD+HD5m8od6SnnTLXxaEX5Uw8dyL
	/0BkQs0TO4+9cBWFkDn8AXqk9H2YJxoX9UxDU1rXF3N/yZVJtvVqaciCx62zayogoIUCUqclpRZ
	tnfQf3BtWNVVX8GPFRBiNFpK9o+7vFlnSURL+grqy8ssMvzgVX/X8K0Df2shLZ7RFsouUeyrr3y
	bAaLv4OSRySgILbPRf4zp8+UARHvrGoyx4HqJew+N4xayYl3/fn8xRZLbbuGl8iMOFT5oomEztj
	+oVBEUUKpfhcs+IrlvOBo1P8Yq5WxoVdMuLzTGrJeZCxJvjrXbbQ==
X-Received: by 2002:a05:6820:80a:b0:71c:20f4:8a31 with SMTP id
 006d021491bc7-71c5fc526b7mr5433829eaf.71.1797218705479; Sun, 13 Dec 2026
 19:25:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261109-bcma-ac-rev1-v4-0-de1262c18b54@mythread.it> <20261109-bcma-ac-rev1-v4-7-de1262c18b54@mythread.it>
In-Reply-To: <20261109-bcma-ac-rev1-v4-7-de1262c18b54@mythread.it>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 13 Dec 2026 19:24:29 -0800
X-Gm-Features: Aa3M54oJAEFo3mrbBNKMqy8a32POzdqD7wQKEsaNEcAmqhdiWBoW3IYL5PVH9u4
Message-ID: <CABOQOSX88gp=TLkoUGe_+mXzdQXNw4ZM1fMZckETpM-kN7UYPw@mail.gmail.com>
Subject: Re: [PATCH wireless-next v4 07/10] firmware: bcm47xx_sprom: read
 ledbh4..ledbh15 from NVRAM
To: Alessio Ferri <alessio.ferri@mythread.it>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_192506_782621_5C01C55E 
X-CRM114-Status: GOOD (  31.76  )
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

On Sun, 13 Dec 2026 at 16:09, Alessio Ferri <alessio.ferri@mythread.it> wrote:
>
> Add gpio_ext[] for the LED behaviours of GPIO 4-15 and fill it from
> NVRAM ledbh4..ledbh15.
>
> bcm47xx_fill_sprom() is reached only through the SPROM fallback, so the
> NVRAM of a bcma device with a SPROM of its own is never read. Add
> bcm47xx_sprom_fill_bcma_nvram(), which bcma calls after extracting the
> SPROM, to read the variables the SPROM has no word for on top of it.
> The bcma prefix lookup moves into a helper shared by both paths.
This patch causes bcma and bcm47xx_sprom to be quite tightly coupled.
Would be better if this feature still works when bcma=m. This mainly
matters on ARM SoCs.
I'll let the maintainers decide if this is okay or not.

>
> Signed-off-by: Alessio Ferri <alessio.ferri@mythread.it>
> ---
>  drivers/bcma/sprom.c                      |  3 ++
>  drivers/firmware/broadcom/bcm47xx_sprom.c | 86 +++++++++++++++++++++++--------
>  include/linux/bcm47xx_sprom.h             | 15 ++++++
>  include/linux/ssb/ssb.h                   |  1 +
>  4 files changed, 83 insertions(+), 22 deletions(-)
>
> diff --git a/drivers/bcma/sprom.c b/drivers/bcma/sprom.c
> index 339111519..0d562d5d4 100644
> --- a/drivers/bcma/sprom.c
> +++ b/drivers/bcma/sprom.c
> @@ -11,6 +11,7 @@
>
>  #include <linux/bcma/bcma.h>
>  #include <linux/bcma/bcma_regs.h>
> +#include <linux/bcm47xx_sprom.h>
>  #include <linux/pci.h>
>  #include <linux/io.h>
>  #include <linux/dma-mapping.h>
> @@ -847,6 +848,8 @@ int bcma_sprom_get(struct bcma_bus *bus)
>                 else
>                         bcma_sprom_extract_r8(bus, sprom);
>                 kfree(sprom);
> +               /* Most hosts have no NVRAM: ignore the result. */
> +               bcm47xx_sprom_fill_bcma_nvram(bus, &bus->sprom);
>         }
>
>         return err;
> diff --git a/drivers/firmware/broadcom/bcm47xx_sprom.c b/drivers/firmware/broadcom/bcm47xx_sprom.c
> index 956ce2099..e2c4e3307 100644
> --- a/drivers/firmware/broadcom/bcm47xx_sprom.c
> +++ b/drivers/firmware/broadcom/bcm47xx_sprom.c
> @@ -29,6 +29,7 @@
>  #include <linux/bcm47xx_nvram.h>
>  #include <linux/bcm47xx_sprom.h>
>  #include <linux/bcma/bcma.h>
> +#include <linux/err.h>
>  #include <linux/etherdevice.h>
>  #include <linux/hex.h>
>  #include <linux/if_ether.h>
> @@ -204,6 +205,20 @@ static void nvram_read_alpha2(const char *prefix, const char *name,
>         memcpy(val, buf, 2);
>  }
>
> +/* Variables read from NVRAM whether or not the SPROM itself comes from it. */
> +static void bcm47xx_sprom_fill_nvram_only(struct ssb_sprom *sprom,
> +                                         const char *prefix, bool fallback)
> +{
> +       char name[sizeof("ledbh15")];
> +       int i;
> +
> +       for (i = 0; i < ARRAY_SIZE(sprom->gpio_ext); i++) {
> +               snprintf(name, sizeof(name), "ledbh%d", i + 4);
> +               nvram_read_u8(prefix, NULL, name, &sprom->gpio_ext[i], 0xff,
> +                             fallback);
> +       }
> +}
> +
>  /* This is one-function-only macro, it uses local "sprom" variable! */
>  #define ENTRY(_revmask, _type, _prefix, _name, _val, _allset, _fallback) \
>         if (_revmask & BIT(sprom->revision)) \
> @@ -241,6 +256,8 @@ static void bcm47xx_sprom_fill_auto(struct ssb_sprom *sprom,
>         ENTRY(0xfffffffe, u8, pre, "ledbh1", gpio1, 0xff, fb);
>         ENTRY(0xfffffffe, u8, pre, "ledbh2", gpio2, 0xff, fb);
>         ENTRY(0xfffffffe, u8, pre, "ledbh3", gpio3, 0xff, fb);
> +       if (sprom->revision)
> +               bcm47xx_sprom_fill_nvram_only(sprom, pre, fb);
>
>         ENTRY(0x0000070e, u16, pre, "pa0b0", pa0b0, 0, fb);
>         ENTRY(0x0000070e, u16, pre, "pa0b1", pa0b1, 0, fb);
> @@ -811,45 +828,70 @@ static void bcm47xx_sprom_apply_prefix_alias(char *prefix, size_t prefix_size)
>         }
>  }
>
> -static int bcm47xx_get_sprom_bcma(struct bcma_bus *bus, struct ssb_sprom *out)
> +/*
> + * The NVRAM prefix of a bcma bus's variables: pci/<bus>/<slot>/ or its
> + * devpathN alias for a PCI device, sb/<core>/ for the SoC's own core.
> + * Returns the prefix, NULL for a SoC bus without an 802.11 core, or an
> + * error pointer for a host type NVRAM knows nothing about. *fallback is
> + * set when the caller may fall back to unprefixed variables.
> + */
> +static char *bcm47xx_sprom_bcma_prefix(struct bcma_bus *bus, char *buf,
> +                                      size_t size, bool *fallback)
>  {
> -       struct bcma_boardinfo *binfo = &bus->boardinfo;
>         struct bcma_device *core;
> -       char buf[10];
> -       char *prefix;
> -       bool fallback = false;
>
> +       *fallback = false;
>         switch (bus->hosttype) {
>         case BCMA_HOSTTYPE_PCI:
> -               memset(out, 0, sizeof(struct ssb_sprom));
>                 /* On BCM47XX all PCI buses share the same domain */
>                 if (IS_ENABLED(CONFIG_BCM47XX))
> -                       snprintf(buf, sizeof(buf), "pci/%u/%u/",
> +                       snprintf(buf, size, "pci/%u/%u/",
>                                  bus->host_pci->bus->number + 1,
>                                  PCI_SLOT(bus->host_pci->devfn));
>                 else
> -                       snprintf(buf, sizeof(buf), "pci/%u/%u/",
> +                       snprintf(buf, size, "pci/%u/%u/",
>                                  pci_domain_nr(bus->host_pci->bus) + 1,
>                                  bus->host_pci->bus->number);
> -               bcm47xx_sprom_apply_prefix_alias(buf, sizeof(buf));
> -               prefix = buf;
> -               break;
> +               bcm47xx_sprom_apply_prefix_alias(buf, size);
> +               return buf;
>         case BCMA_HOSTTYPE_SOC:
> -               memset(out, 0, sizeof(struct ssb_sprom));
>                 core = bcma_find_core(bus, BCMA_CORE_80211);
> -               if (core) {
> -                       snprintf(buf, sizeof(buf), "sb/%u/",
> -                                core->core_index);
> -                       prefix = buf;
> -                       fallback = true;
> -               } else {
> -                       prefix = NULL;
> -               }
> -               break;
> +               if (!core)
> +                       return NULL;
> +               snprintf(buf, size, "sb/%u/", core->core_index);
> +               *fallback = true;
> +               return buf;
>         default:
> +               return ERR_PTR(-EINVAL);
> +       }
> +}
> +
> +int bcm47xx_sprom_fill_bcma_nvram(struct bcma_bus *bus, struct ssb_sprom *out)
> +{
> +       char buf[10];
> +       char *prefix;
> +       bool fallback;
> +
> +       prefix = bcm47xx_sprom_bcma_prefix(bus, buf, sizeof(buf), &fallback);
> +       if (IS_ERR(prefix))
> +               return PTR_ERR(prefix);
> +       bcm47xx_sprom_fill_nvram_only(out, prefix, fallback);
> +       return 0;
> +}
> +
> +static int bcm47xx_get_sprom_bcma(struct bcma_bus *bus, struct ssb_sprom *out)
> +{
> +       struct bcma_boardinfo *binfo = &bus->boardinfo;
> +       char buf[10];
> +       char *prefix;
> +       bool fallback;
> +
> +       prefix = bcm47xx_sprom_bcma_prefix(bus, buf, sizeof(buf), &fallback);
> +       if (IS_ERR(prefix)) {
>                 pr_warn("Unable to fill SPROM for given bustype.\n");
> -               return -EINVAL;
> +               return PTR_ERR(prefix);
>         }
> +       memset(out, 0, sizeof(struct ssb_sprom));
>
>         nvram_read_u16(prefix, NULL, "boardvendor", &binfo->vendor, 0, true);
>         if (!binfo->vendor)
> diff --git a/include/linux/bcm47xx_sprom.h b/include/linux/bcm47xx_sprom.h
> index 40a7da3ef..47e9922ec 100644
> --- a/include/linux/bcm47xx_sprom.h
> +++ b/include/linux/bcm47xx_sprom.h
> @@ -9,6 +9,7 @@
>  #include <linux/types.h>
>  #include <linux/vmalloc.h>
>
> +struct bcma_bus;
>  struct ssb_sprom;
>
>  #ifdef CONFIG_BCM47XX_SPROM
> @@ -28,4 +29,18 @@ static inline int bcm47xx_sprom_register_fallbacks(void)
>  };
>  #endif
>
> +/*
> + * Fill the NVRAM-only variables of a bcma bus whose SPROM was read from the
> + * device. Like the SPROM fallback, only with bcma built in.
> + */
> +#if defined(CONFIG_BCM47XX_SPROM) && IS_BUILTIN(CONFIG_BCMA)
> +int bcm47xx_sprom_fill_bcma_nvram(struct bcma_bus *bus, struct ssb_sprom *out);
> +#else
> +static inline int bcm47xx_sprom_fill_bcma_nvram(struct bcma_bus *bus,
> +                                               struct ssb_sprom *out)
> +{
> +       return -EOPNOTSUPP;
> +}
> +#endif
> +
>  #endif /* __BCM47XX_SPROM_H */
> diff --git a/include/linux/ssb/ssb.h b/include/linux/ssb/ssb.h
> index a89bdbf56..91de70aa3 100644
> --- a/include/linux/ssb/ssb.h
> +++ b/include/linux/ssb/ssb.h
> @@ -76,6 +76,7 @@ struct ssb_sprom {
>         u8 gpio1;               /* GPIO pin 1 */
>         u8 gpio2;               /* GPIO pin 2 */
>         u8 gpio3;               /* GPIO pin 3 */
> +       u8 gpio_ext[12];        /* GPIO pins 4-15, NVRAM ledbh4-15 only */
>         u8 maxpwr_bg;           /* 2.4GHz Amplifier Max Power (in dBm Q5.2) */
>         u8 maxpwr_al;           /* 5.2GHz Amplifier Max Power (in dBm Q5.2) */
>         u8 maxpwr_a;            /* 5.3GHz Amplifier Max Power (in dBm Q5.2) */
>
> --
> 2.34.1
>
>

_______________________________________________
b43-dev mailing list
b43-dev@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/b43-dev
