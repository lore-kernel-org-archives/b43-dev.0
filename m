Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE137606A31D
	for <b43-dev@archiver.kernel.org>; Wed,  9 Dec 2026 00:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z0iRMCHj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=dLQab0U3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Date:Message-ID:Subject:To:From:
	List-Unsubscribe-Post:MIME-Version:Reply-To:Cc:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Owner;
	bh=4qOZdoEPnMCEUkNDYPJxiuJUp+FtHLetzVgqE/1qwB0=; b=Z0iRMCHj5ZVNsvxBv6jHhjCw+4
	YxBEk11iye1lZ9/VzjRsn9AktG5AcX4hCUe5+gIMGBVuYI8X2lgrP7521SiW69dxVIQXDtaLU0att
	LpuLBhR+/0a2l51JqQRUF5lNfFbBkVczBgPMP+EesB5d2h2X6dJgvIHBDIKUIWn9GvEg7e4ReDsxJ
	DIYXU7Y49ceRUelb1hEcTS9dhuk0KXlkrPVtoA4DzaqJEU78ZFiE1DZYLpNNCtWugXSeTmbgWpKJj
	bBJ7Hp/FIB+5h6SXucLj+VJJdsA2PmSM/R25gmxGKLOiuDhYh5JzWqN2FW5O9mbWe0G5cRWJDbqpM
	2h5scBIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb5Ia-0000000Abqu-0G5v;
	Wed, 09 Dec 2026 00:12:44 +0000
Received: from blh4s.11423.manager.combzmail.jp ([182.48.45.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb5IP-0000000AbqM-3IZN
	for b43-dev@lists.infradead.org;
	Wed, 09 Dec 2026 00:12:36 +0000
Received: by blh4s.11423.manager.combzmail.jp (ESMTPstandard, from userid 0)
	id 4jkbrB6PnSz1N; Wed,  9 Dec 2026 00:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=trust.mailmsg.net;
 h=Content-Type: Date: Message-ID: Subject: To: From: List-Unsubscribe:
 List-Unsubscribe-Post: MIME-Version: Content-Transfer-Encoding: from:
 sender: sender: reply-to: reply-to: subject: date: message-id: to: cc: cc:
 bcc: bcc: mime-version: content-type: content-transfer-encoding:
 content-id: content-id: content-description: content-description:
 resent-date: resent-date: resent-from: resent-from: resent-sender:
 resent-sender: resent-to: resent-to: resent-cc: resent-cc:
 resent-message-id: resent-message-id: in-reply-to: in-reply-to:
 references: references: list-id: list-id: list-help: list-help:
 list-unsubscribe: list-unsubscribe-post: list-subscribe: list-subscribe:
 list-post: list-post: list-owner: list-owner: list-archive: list-archive;
 q=dns/txt; s=tps-dkim; t=1796774527; x=1796803327;
 bh=XXGvqIAkuCUnTvgHKrrpJpPxlDF5muJAimm8vFuWpAc=;
 b=dLQab0U3zQbaKq17HqPG1mWB4uoCUXgUgnm7XfwPCVow1H6X9MMmGxJ29CpF2lNsOOon70Igr
 F9AWg3lG0WEBH4m6kDOBinrpeA21YASTnJNKfFDxXtkw6ombq4wtB8qxfRGq5+h6zD04dTJ998P
 pXezQY6XEqnWDDi81u7eBkvx/4A56uCPiByYViU0FP44xs6w51Tib132yFv6r8O2TviZzR1xJS8
 196NEejGTmPYToV8Ps9exTWgZUsnYdb7HWYDDmwVN/W3EDaYQEmaoEDKTwnhBKpB8V8OMRXBvyp
 zHz4RXLLg2ToFsYB04HlE5hGgehX7OT0Jke+oKreUHgQ==
X-Listid: Publication-8cb5c47c0b504601aa880604a5bae682
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
List-Unsubscribe-Post: List-Unsubscribe=One-Click
X-Ip-Auth: cb3-702213c020075b15efb42a192acd1c7d5bbfd0ebe85a47718a41b-e919747ecc71
From: =?UTF-8?B?55+z5baLIOe0l+Wtow==?= <info@fc-webinar.jp>
To: b43-dev@lists.infradead.org
Subject: =?UTF-8?B?44Ku44ON44K56KiY6Yyy44Gr6KqN5a6a44GV44KM?=
 =?UTF-8?B?44Gf44CB6LK35Y+W44OT44K444ON44K5?=
Message-ID: <3Sgn0frICDFPbLkx3JT4MA-1796774498188@fc-webinar.jp>
Date: Wed, 09 Dec 2026 00:01:38 +0000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_161233_965841_590B31E9 
X-CRM114-Status: UNSURE (   1.64  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 2.4 (++)
X-BeenThere: b43-dev@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: b43/b43legacy Linux driver discussions <b43-dev.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/b43-dev/>
List-Post: <mailto:b43-dev@lists.infradead.org>
List-Help: <mailto:b43-dev-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/b43-dev>,
 <mailto:b43-dev-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "b43-dev" <b43-dev-bounces@lists.infradead.org>
X-Spam-Status: No, score=-0.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

44CACuOAgOaWsOimj+S6i+alreOChOOCteOCpOODieODk+OCuOODjeOCueOCkuOBiuaOouOBl+OB
rue1jOWWtuiAheanmOOBuArjgIAK44CACuOAgOS7leWFpeOCjOOBn+eerOmWk+OBq+WIqeebiuOB
jOeiuuWumuOBmeOCi+OAggrjgIDosrflj5blpKflkInjgaDjgZHjga7jg5Pjgrjjg43jgrnjg6Lj
g4fjg6vjgpLjgZTntLnku4vjgZnjgosK44CAMzDliIbjgrvjg5/jg4rjg7zjga7jgZTmoYjlhoXj
gafjgZnjgIIK44CACuOAgOOBk+OBruS6i+alreOBr+OAgeS7iuOBhOOCi+ekvuWToTHkurrjgafj
gIEx5pelNeS6uuOBruadpeW6l+OBquOBruOBqwrjgIDlo7LkuIox5YSE6LaF44KS54uZ44GI44G+
44GZ44CCCuOAgArjgIDlnKjluqvjg6rjgrnjgq/jgpLjgbvjgbzjgrzjg63jgavmipHjgYjjgabj
grnjgr/jg7zjg4jjgafjgY3jgovjgZ/jgoEK44CA5pyq57WM6aiT44Gn44KC5oiQ5Yqf56K6546H
44GM6auY44GE44GT44Go44GM54m55b6044Gn44GZ44CCCgrjgIDjgZ3jgozjga/jgarjgZzjgYvv
vJ8K44CA44Gc44Gy5LiA5bqm44CB5YSy44GR44Gu44Kr44Op44Kv44Oq44KS44GU6Kan44GP44Gg
44GV44GE44CCCuOAgAotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tIEZD44Kq44Oz44Op
44Kk44Oz6Kqs5piO5LyaIC0tLS0tLQoK44CA5YWo5Zu9Miw0MDDlupfoiJfnqoHnoLTvvIExMOW5
tOmWk+OBruW6l+iIl+e2mee2mueOhzk2LjTvvIUKCuOAgOOAgOOAgOOAgCDigJzosrflj5blsILp
loDigJ3jgaDjgYvjgonjgZPjgZ3lj6/og73jgavjgarjgosK44CA44CA44CA44CA5L2O44Oq44K5
44KvIMOXIOmrmOWPjuebiuOBruODk+OCuOODjeOCueODouODh+ODqwoK44CA44CA44CA44CA44CA
44CA77yc6KaW6IG05LqI57SE44Gv44GT44Gh44KJ77yeCuOAgOOAgOOAgGh0dHBzOi8vZmMta2Fp
dG9yaWRhaWtpY2hpLmpwLzI2LwoKCuOAgOaPkCDkvpvvvJrmoKrlvI/kvJrnpL7jgqjjg7Pjg5Hj
g6/jg7zvvIjosrflj5blpKflkIlGQ+acrOmDqO+8iQrjgIDml6Ug56iL77yaMTIvMjLvvIjngavv
vIkxNDowMC0xNDozMAotLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0KCuOAgOKXhyDoqqzmmI7kvJrjgrPjg7Pjg4bjg7Pjg4QK44CA44O75LuV
5YWl44KM44Gf556s6ZaT44Gr5Yip55uK56K65a6a44Gu5LuV57WE44G/CuOAgOODu+ODquOCteOC
pOOCr+ODq+W6l+OBqOOBruKAnOacrOizqueahOOBqumBleOBhOKAnQrjgIDjg7vmnKrntYzpqJPj
gafjgoLmn7vlrprjgafjgY3jgovku5XntYTjgb8K44CA44O744Oh44Or44Kr44Oq44CB44Ok44OV
44Kq44Kv44Go44Gu56u25LqJ5YSq5L2N5oCnCuOAgOODu+aWsOimj+S6i+alreOBqOOBl+OBpuOB
ruWPjuebiuaAp++8j+ODquOCueOCr++8j+e2mee2muaApwoKCuOAgOWcqOW6q+ODu+S+oeagvOWk
ieWLleODu+izh+mHkeS4jei2s+OBruKAnOS4ieWkp+ODquOCueOCr+KAneOCkuaOkumZpArjgIDk
uIDoiKznmoTjgarjg6rjg6bjg7zjgrnkuovmpa3jga/jgIHku5XlhaXjgozlvozjgIHosqnlo7Lj
gb7jgaflnKjluqvjgpLmirHjgYjjgovjgZ/jgoEK44CA44CA44O75Zyo5bqr44Oq44K544KvCuOA
gOOAgOODu+S+oeagvOWkieWLleODquOCueOCrwrjgIDjgIDjg7vos4fph5HkuI3otrPjg6rjgrnj
gq8K44CA44GT44GuM+OBpOOBjOmBv+OBkeOCieOCjOOBvuOBm+OCk+OAggrjgIAK44CA44GX44GL
44GX44CB6LK35Y+W5aSn5ZCJ44Gu4oCc6LK35Y+W5bCC6ZaA4oCd44Oi44OH44Or44Gv44GT44GT
44KS5a6M5YWo44Gr5pat44Gh5YiH44KL44GT44Go44GnCuOAgOOAjOiyt+OBhOWPluOCiu+8neWI
qeebiueiuuWumuOAjeOBjOaIkOeri+OBl+OBvuOBmeOAggoK44CA5bCR5Lq65pWw44O75bCP44K5
44Oa44O844K544Gn5oiQ56uL44GZ44KL44Gf44KB44CBCuOAgOWFqOWbvTIsNDAw5bqX6IiX44G+
44Gn5ouh5aSn44GZ44KL44CB6auY44GE5Y+O55uK5oCn44Go57aZ57aa5oCn44KS5a6f6Ki844GX
44Gm44GE44G+44GZ44CCCgoK44CA5biC5aC044Gv5Ly444Gz57aa44GR44CB44GX44GL44GX5bqX
6IiX44Gv5LiN6Laz44GX44Gm44GE44G+44GZCuOAgOODquODpuODvOOCueW4guWgtOOBr+aLoeWk
p+OCkue2muOBkeOBpuOBhOOBvuOBmeOBjOOAgQrjgIDjgZ3jga7pnIDopoHjgavlr77jgZfjgabl
upfoiJfmlbDjgYzov73jgYTjgaTjgYTjgabjgYTjgarjgYTjga7jgYznj77nirbjgafjgZnjgIIK
CgrjgIDku4rlm57jga7oqqzmmI7kvJrjgafjga/jgIHlhLLjgZHjga7jgqvjg6njgq/jg6rjg7vl
j47nm4rmgKfjg7vjg6rjgrnjgq/mp4vpgKDjg7vntpnntprmgKfjgavjgaTjgYTjgaYK44CA44Kq
44O844OK44O86KaW54K544Gn5a6f5L6L44Gr5Z+644Gl44GE44Gm6Kej6Kqs44GE44Gf44GX44G+
44GZ44CCCuOAgArjgIDmlrDopo/kuovmpa3jga7nq4vjgaHkuIrjgZLjgpLjgZTmpJzoqI7kuK3j
ga7mlrnjga/jgIEK44CA44Gc44Gy44GU6KaW6IG044GP44Gg44GV44GE44CCCuOAgArjgIDvvJzo
qbPntLDjga/jgZPjgaHjgonvvJ4K44CAaHR0cHM6Ly9mYy1rYWl0b3JpZGFpa2ljaGkuanAvMjYv
CuOAgArilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIEK44OV44Op44Oz44OB44Oj44Kk44K644K744Of44OK44O86YGL5Za25LqL
5YuZ5bGACumbu+ipse+8mjAxMjAtODg5LTg1OQrkvY/miYDvvJrmnbHkuqzpg73kuK3lpK7ljLrp
ioDluqc3LTEzLTYK4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSB4pSB4pSB4pSB4pSB4pSB4pSBCuS7iuW+jOOBlOahiOWGheOBjOS4jeimgeOBquaWueOBr+S4
i+iomOOBq+OBpuOBiuaJi+e2muOBjeOCkuOBiumhmOOBhOOBhOOBn+OBl+OBvuOBmeOAggpodHRw
czovL2ZjLWthaXRvcmlkYWlraWNoaS5qcC9tYWlsLwrilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYjQzLWRldiBtYWlsaW5nIGxpc3QKYjQz
LWRldkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vYjQzLWRldgo=
