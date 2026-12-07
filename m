Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91143606A31F
	for <b43-dev@archiver.kernel.org>; Mon,  7 Dec 2026 01:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wjGzQegB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=speedmail.ch header.i=@speedmail.ch header.a=rsa-sha256 header.s=dkim header.b=t/jQZpIX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:To:From:Subject:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/pLEuiT4bElzeL8891mciNpjAJU+xzMZrfd5F3ATE4g=; b=wjGzQegBxhAzwcgHPGI7V71G/H
	eS0XeDY6hv2yqTDSlsy0Z/iuBxjWDOTm5kDTVoH2ndku6YiCnULbOnSkuwlfXRj/6PV/+vlzz8oKa
	/Ix2gEnFlHWmHccbEe5beqTl8i3CZfeI+lYRTzNOSkGKPsBQqqeHeCbLMSPLYfZUYJrjYOT7irHkZ
	ttZDv4NToZV/X3sWEqhiGbQIq4QjxSMOtXNV1WVmMZ+SapSncLaAW0I+DxI14h+tmdJrF1Z+VIcA5
	NfiWQYNgck82jRkVPgve5knsBAj8GZ7YPHGegAQy0wNTf02Ie+kdJGws23qtvqbH7b915XuMSexjW
	aTeRayjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNAs-00000004I2G-3swN;
	Mon, 07 Dec 2026 01:05:50 +0000
Received: from mail.speedmail.ch ([89.117.60.245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNAk-00000004I0c-3VSO
	for b43-dev@lists.infradead.org;
	Mon, 07 Dec 2026 01:05:44 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 42C19403BA;
	Mon, 07 Dec 2026 02:05:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=speedmail.ch;
	s=dkim; t=1796605533; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding; bh=TjO6ssmVfvFBP2bcrH7w+ElESelhoMzsq49YyJnQujQ=;
	b=t/jQZpIXPqXShDLikZaD1UmAUCb4y7MOqvjR6PtsbPZSM2Qp1RcYjQWcnEb1apht2RpvBD
	k7MmQudDIyDhf8OXPN9ABSsSI0XKQjJmdbTbtd9nnWF7XemtbBdmpGycXksOBouRBCLt/j
	3XrM7ekKV4IJlPYa8Ka6JjWG03MoDr2SmCEHF1JqpMhx/ExCcPiIpWaQYHCrPyHuTt6C1A
	QF7I4I6KGwqoNdWtkCvH8xwukps3NaSP2Fz92DmmRzDgrw11zlBlg3hgvCc74ZrB73wNrC
	D6w6PdHuaffGJhoh1Tsv1c+m4bQFnhU2FadUAl26wJnOGDw4kLMnRnBXoZcNbQ==
Message-ID: <92291c266ad4cba3a597cdad798912754597c268.camel@speedmail.ch>
Subject: [BUG] b43: N-PHY on 5 GHz keeps the 20 us slot time from the
 initvals
From: Patrick Kormann <pkormann@speedmail.ch>
To: linux-wireless@vger.kernel.org, b43-dev@lists.infradead.org
Date: Mon, 07 Dec 2026 02:05:42 +0100
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_170543_045154_388D8469 
X-CRM114-Status: UNSURE (   6.87  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hello,

I think b43 has a slot time bug on N-PHY cards on 5 GHz. I found it
while
fixing the same bug in the FreeBSD bwn driver, which shares b43's
design.
I have not tested it on Linux, so please treat it as a pointer, not as
a
verified Linux bug.

b43_set_slot_time() in drivers/net/wireless/broadcom/b43/main.c returns
early on 5 GHz:

    if (b43_current_band(dev->wl) == NL80211_BAND_5GHZ)
            return;
    b43_write16(dev, B43_MMIO_IFSSLOT, 510 + slot_time);

For N-PHY, b43 loads the same initvals for both bands (n0bsinitvals16).
On a BCM43224 (N-PHY rev 6, radio 2056, core rev 23, firmware 666.2),
those initvals leave the IFS slot register (0x684) at 0x212, i.e.
510 + 20 us: the long 2.4 GHz slot. Nothing else in b43 writes it, so
on
5 GHz the card would back off with 20 us slots instead of 9 us.

brcmsmac (brcms_b_update_slot_timing()) programs the register on both
bands.

In FreeBSD's bwn, setting 510 + 9 on 5 GHz (and shm 0x0010 = 9) roughly
doubled TCP throughput in both directions on a busy 5 GHz channel
(about 5 -> 10 Mbit/s with everything else unchanged).

The FreeBSD fix, for reference:
https://github.com/sirdir1972/freebsd-bwn-bcm43224-11n-fixes

Possible fix for b43 (untested on Linux): for 5 GHz, write 510 + 9
instead of returning, for example:

    if (b43_current_band(dev->wl) == NL80211_BAND_5GHZ)
            slot_time = 9;
    b43_write16(dev, B43_MMIO_IFSSLOT, 510 + slot_time);

I can test a patch on FreeBSD hardware only, but I'm happy to answer
questions. The analysis was done with the help of an AI coding
assistant;
the register values above were measured on the real card.

Regards,
Patrick

_______________________________________________
b43-dev mailing list
b43-dev@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/b43-dev
