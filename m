Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAD8606A336
	for <b43-dev@archiver.kernel.org>; Tue, 22 Dec 2026 00:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FIPxtHiA;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=fHnFWHWQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eNQzadYVgCU4SdOWXsmqUnTRbCubW08LUZKBLTRYmg4=; b=FIPxtHiAHgIvN0AWkYo+9xxT78
	tFl/fIdR/+1zumM4biA7mO4bLE1ZH4vVYJoSyDxx/LLQiPg7hNhC32AN3ohhGOXQ8N0cutoaCUL6A
	e40TRkIzoxFJjBwj8s60YNWCsP303fDczFht7mb9PrKBoE/sB0LD2NpkO6PcPEBag5pXBCQI87nDQ
	qQnYtXLKUiz/dddbsZG0niBjJ1U8R+GIxoIck7tAYVvpgw9toPf48nQ8dXAZtOI3rVzGDtZ6JGfQ9
	+2hPOGmPNcR8cFN+WVY3PD4cfp2miDaMyF3CCiEO8ZQs2weEJCGuODQHV9von1jk9VqLR/QWZcjOZ
	fBnxjqlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfo6e-00000009PE3-3u7D;
	Tue, 22 Dec 2026 00:51:56 +0000
Received: from azure-sdnproxy.icoremail.net ([13.76.78.106])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfo6b-00000009PDe-1A1E
	for b43-dev@lists.infradead.org;
	Tue, 22 Dec 2026 00:51:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=IlhfsFkoh6aZUay9bHD5KawqWPsAGwZqlx9IqKCqRc0=;
	b=fHnFWHWQC+UrQRloDr1lNDFE+Bx9BpvryeRUTx5JaNvoA/8r5lN1XMaaAq/a4o
	kVjXmOdchmUjie6OSMvaDpjV5FJ/w24E4Az0geriYvWZRkuOngy/7F9KJGZrCzRm
	RgFvAmLOHudIZWuZk+IssCQKvrXoOBXZV0GqcxRCB+Pdo=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgAHtx6iySlrg5a_AA--.45280S2;
	Tue, 22 Dec 2026 08:51:46 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wC3ouqgySlr1aEzAQ--.49655S2;
	Tue, 22 Dec 2026 08:51:45 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Michael Buesch <m@bues.ch>, Arnd Bergmann <arnd@arndb.de>
Cc: linux-wireless@vger.kernel.org, b43-dev@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: b43legacy: release irq_lock before b43legacy_synchronize_irq()
Date: Tue, 22 Dec 2026 08:51:44 +0800
Message-ID: <179790070446.243262.10527065977252101337@whu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: Bg4BCgAHtx6iySlrg5a_AA--.45280S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7tFy7tF1kGF4UCr15Ww15Jwb_yoW8Kr43pF
	srX3Zxtw1UXr4UWa9rCw47ZFyfW3Z5GrWUWrWFvw4xZr45X34rZw1fXa42qFW5tF9rXw4v
	qF18ta4rWFs5u3DanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkab7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8E
	rcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4UJVWxJr1lIxAIcVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07jdqXLUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYJCGspRzULVAACso
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_165153_651189_870B41C1 
X-CRM114-Status: UNSURE (   9.85  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

b43legacy_op_bss_info_changed() acquires wl->irq_lock via
spin_lock_irqsave() and calls b43legacy_synchronize_irq(dev) ->
synchronize_irq() while still holding wl->irq_lock, violating
b43legacy_synchronize_irq()'s requirement that irq_lock must not be held.
Because b43legacy_interrupt_handler() acquires dev->wl->irq_lock, any
concurrent or shared-line interrupt causes a hard spinlock deadlock
inside synchronize_irq().

Flush the IRQ mask write, temporarily release wl->irq_lock around
b43legacy_synchronize_irq(dev), and re-mask B43legacy_MMIO_GEN_IRQ_MASK
after reacquiring wl->irq_lock (in case an in-flight tasklet restored
dev->irq_mask before draining).  wl->mutex remains held across the
entire operation, serializing device state changes.

Fixes: 3f0d843b5c94 ("b43/legacy: fix beacon change processing")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/net/wireless/broadcom/b43legacy/main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/broadcom/b43legacy/main.c b/drivers/net/wireless/broadcom/b43legacy/main.c
index a960b49b2943..375efe6df9b5 100644
--- a/drivers/net/wireless/broadcom/b43legacy/main.c
+++ b/drivers/net/wireless/broadcom/b43legacy/main.c
@@ -2829,7 +2829,11 @@ static void b43legacy_op_bss_info_changed(struct ieee80211_hw *hw,
 	b43legacy_write32(dev, B43legacy_MMIO_GEN_IRQ_MASK, 0);
 
 	if (changed & BSS_CHANGED_BSSID) {
+		b43legacy_read32(dev, B43legacy_MMIO_GEN_IRQ_MASK); /* flush */
+		spin_unlock_irqrestore(&wl->irq_lock, flags);
 		b43legacy_synchronize_irq(dev);
+		spin_lock_irqsave(&wl->irq_lock, flags);
+		b43legacy_write32(dev, B43legacy_MMIO_GEN_IRQ_MASK, 0);
 
 		if (conf->bssid)
 			memcpy(wl->bssid, conf->bssid, ETH_ALEN);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0


_______________________________________________
b43-dev mailing list
b43-dev@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/b43-dev
