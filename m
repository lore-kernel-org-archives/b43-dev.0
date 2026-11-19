Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E03F60A2634
	for <b43-dev@archiver.kernel.org>; Thu, 19 Nov 2026 17:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0P0rbPIQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ep1qAhCJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	Mime-Version:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=VubqCmfq4Psv0V4UEfDiAdpR282eivcYQbxVMbRqQLI=; b=0P0rbPIQPyvm90v3oZm0d75SWq
	4VPvy2xBHdHPQRNIYP8GkKDTSJDkVm+8x/9093qNY/1aTMozyqQsrYIh6t54uIkUzSThhvw7bObCj
	QW+1dgn+dq8VIp4g0MM8+o8TEFjzjmBhqadBSVHlBboPh/dfRBMb1hP/ENjjoOq1L2zf75u6IWiVL
	GDs/JU61+W8lxEB+fM7g1N9iAFN9mdQ3iJJgZ+a9l6CYNaKErAf9VAxef0KAd14GO9oL5FCz/YCP/
	E+Nyih8zfkrnDT4VKeG0Xqkp6cWl9D6XedG0zg+wbHrYlNuKoSnC7ihuxwMPusuYj3aTCZgMNYglu
	vjvdm8LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xU5Z1-0000000CmDS-4C6G;
	Thu, 19 Nov 2026 17:04:48 +0000
Received: from mail-dl1-x1247.google.com ([2607:f8b0:4864:20::1247])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xU5Yw-0000000CmC2-0noX
	for b43-dev@lists.infradead.org;
	Thu, 19 Nov 2026 17:04:43 +0000
Received: by mail-dl1-x1247.google.com with SMTP id a92af1059eb24-1af203073e0so2628350c88.1
        for <b43-dev@lists.infradead.org>; Thu, 19 Nov 2026 09:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795107881; x=1795712681; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nOpfnyLydw75pNNoS2jndLIyVUsH8pHMIY6wExaOazs=;
        b=ep1qAhCJNjSyh1wr/ZlzS/1xNFI+MyRaAGql75lxjwjDAiI+Ssp4dDbHNQ+lnPaM0d
         U7aSz62aM/pLrF1xTh0Nc3lTLUdjwQSilxnJMgm202bkb7OrYk/xYse/FxeM+1GY69rv
         F3IWrfzgd+cpQV1JBMMF6XmMmXmnIa5wE4MlMA4kNPXYLstdkTE3B8V+A0ZwybIxcKpy
         YzZNlw3chK073oZBN2NbkF8CQddX7ezsXRF0z4CyQ42qxeYG1QEe1C3Ko1yH9T9z34xi
         Eya7tK/GXtl21wkSQ+0T/TgMqbnqg94RDt1d9JtDR9M3elFhxnPOzELlzpbQGsh1BYrH
         oWPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795107881; x=1795712681;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nOpfnyLydw75pNNoS2jndLIyVUsH8pHMIY6wExaOazs=;
        b=BXm6ugsLOch7qCSBrZAT8Ds2ffaI/qmt1FeV1e2i68qULirDq9Z1LdzioOIgO1LRh+
         X1Xe0nrZFGhiyljA1o2IruQfAYUCwSjOGX2QWp548f8fZeL4qDynHNB23Zt3QdRXJVE2
         +HcAOHyftzGOWGsLxAESBcxxd0yfqrkNTTKNL7BrjYrVjSOSiwA0UDJ93Ei+R48otVTS
         0KHYNK5Hn472MD8gQaYsKDPQ6uRLLjpW7oHonnZ5ddkJnwdMaNe410WWoR2+/uHMgYKG
         GhBbXA14p0FE2m2DL6GzqYSSTYi9idKNDUSBJqEMVV8ENKrFuWr5FElTRamVrZKA9j5x
         tXig==
X-Forwarded-Encrypted: i=1; AL+hErEPV5JiYyO/Ao5STKZh62zOBCol7S1CDOyPBlia/HnWmHflUrZ0DY84mUUVMxoS5IbZOMeQ8WRt@lists.infradead.org
X-Gm-Message-State: APuU4Z9Xotb8Js27QUu71fENen3KcUJM5B0xD2ejTihwAbaVH+xqJAZz
	FTnG/YPi00B5ipaQFPA9jvwlPu4eEDZknyfoBMiSVZPc7iopz8mWDN1H5ZAzbwzg2RMu/uUVXlV
	z+saimC+znA==
X-Received: from dlbur6-n1.prod.google.com ([2002:a05:7022:ea46:10b0:196:1ea7:17b6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4502:20b0:152:9e88:daaa
 with SMTP id a92af1059eb24-1b55690040amr238241c88.36.1795107880543; Thu, 19
 Nov 2026 09:04:40 -0800 (PST)
Date: Thu, 19 Nov 2026 09:04:37 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.708.g77570a6a1d-goog
Message-ID: <20261119170437.1512945-1-irogers@google.com>
Subject: [PATCH] wifi: b43: Use 32-bit signed integers for N-PHY RX IQ
 compensation math
From: Ian Rogers <irogers@google.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, b43-dev@lists.infradead.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261119_090442_231331_9F70EBB4 
X-CRM114-Status: GOOD (  11.90  )
X-Spam-Score: -9.5 (---------)
X-BeenThere: b43-dev@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: b43/b43legacy Linux driver discussions <b43-dev.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/b43-dev/>
List-Post: <mailto:b43-dev@lists.infradead.org>
List-Help: <mailto:b43-dev-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/b43-dev>,
 <mailto:b43-dev-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "b43-dev" <b43-dev-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In b43_nphy_calc_rx_iq_comp(), the intermediate variables tmp, a, and b
are declared as u16, even though the fixed-point calibration arithmetic
shifts 32-bit IQ correlation and power estimates up to bit 30 before
dividing:

  a = -((iq << (30 - iq_nbits)) + (ii >> (1 + arsh)));
  tmp = ii >> arsh;
  a /= tmp;
  ...
  b = (qq << (31 - qq_nbits));
  tmp = ii >> brsh;
  b = int_sqrt(b / tmp - a * a) - (1 << 10);

Truncating these 30/31-bit numerators and ~20-bit denominators to u16
discards their upper bits (frequently collapsing b = qq << (31 -
qq_nbits) to 0 and corrupting the signed division a /= tmp), producing
bogus 10-bit RX IQ calibration coefficients compared to the 32-bit int
implementation in lpphy_calc_rx_iq_comp().

Change tmp, a, and b to s32 so the fixed-point divisions and square-root
input retain full 32-bit signed precision.

Found by enabling Clang's -Wimplicit-int-conversion-on-negation on an
x86_64 allyesconfig build, with AI coding assistant help to audit the
warning and prepare the fix. Verified with a standalone C fixed-point
test and Clang build; not runtime-tested on Broadcom 802.11n hardware.

Fixes: 34a56f2cae86 ("b43: N-PHY: implement calculating RX IQ comp")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/net/wireless/broadcom/b43/phy_n.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/b43/phy_n.c b/drivers/net/wireless/broadcom/b43/phy_n.c
index 007940f3996e..7b020e0fcd93 100644
--- a/drivers/net/wireless/broadcom/b43/phy_n.c
+++ b/drivers/net/wireless/broadcom/b43/phy_n.c
@@ -4482,7 +4482,7 @@ static void b43_nphy_calc_rx_iq_comp(struct b43_wldev *dev, u8 mask)
 	u32 qq;
 	int iq_nbits, qq_nbits;
 	int arsh, brsh;
-	u16 tmp, a, b;
+	s32 tmp, a, b;
 
 	struct nphy_iq_est est;
 	struct b43_phy_n_iq_comp old;
-- 
2.56.1.708.g77570a6a1d-goog


_______________________________________________
b43-dev mailing list
b43-dev@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/b43-dev
