Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1F2606A329
	for <b43-dev@archiver.kernel.org>; Thu, 10 Dec 2026 07:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v5atKvR5;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=kjswLKNB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Date:Message-ID:Subject:To:From:
	List-Unsubscribe-Post:MIME-Version:Reply-To:Cc:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Owner;
	bh=paahplG5pLKjEhp4+oS5AwibaPLFjczAKXhMl+fmBac=; b=v5atKvR5vixcjGbuY+1+c29NNi
	mV9Qa7+u/SCRzrkmBsbCk80bWhftkLTz/va9mamZU4kCQUNv78vocvGic/7OGs5eZqqrGoccDR4/q
	0SjFpzzYSnVjstrXXQusaqX1kWkxsb7u6HmHMX5t8PUtpnABiQ0enwMlciePjNhV3J67BzwCDzpbd
	A/yNuPzYOkiB2ZVOFafZSFPPGIWcuYbZiGco7mydzAS2tb07TZ+hwqyCb3evjc+mH3IdJi5EauCI8
	4+lHRqLHQBg9BY7PwJi6QAQlE8LZgYlW2jCrq4wHFenLq6uQ3vfDybQW3AD+QiC3Rv/9jo/IUYK7T
	G788AHtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYqG-0000000E4Ce-36it;
	Thu, 10 Dec 2026 07:45:28 +0000
Received: from blh4s.31238.manager.combzmail.jp ([49.212.47.32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYq8-0000000E4C3-2vSk
	for b43-dev@lists.infradead.org;
	Thu, 10 Dec 2026 07:45:23 +0000
Received: by blh4s.31238.manager.combzmail.jp (ESMTPstandard, from userid 0)
	id 4jlPrG22qcz1G; Thu, 10 Dec 2026 07:45:18 +0000 (UTC)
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
 q=dns/txt; s=tps-dkim; t=1796872407; x=1796901207;
 bh=36FTMHC+KEAGznuwAgVRlOEMl+TaXvq8TN4si/ld0yQ=;
 b=kjswLKNBrXjPpC8gkufdB6F5YdJApw98JwQQ+2fEgyKUma2JYk9lJbgaz9tG5upWH3bWbJogg
 TFFFLlbqPlirl88g4FdMfqUZZkdH872kkyWrjXaXjgtQnchO9YWY47078KNXtGjPKnVLsq/zrRG
 hsHUL/DtU3UlLBLmO7cELdyo1fgTig4b6Qr0IeSOa6mFdqktpm0i3dUhvZC7aUpzskJhNMAod+C
 dXjaEgTNNLO6kFN6+SResY0fHHzDC05AVHeI6Tqx0q3Yj1jGKLeDYeRU63vDkDV8DE3Occz73eJ
 zTF+uUi4KAkRAOc/KI6BkpNQnC+RXumwN/SbokPGz7tQ==
X-Listid: Publication-4a2f88e5b2214188b3b74e5790803b10
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
List-Unsubscribe-Post: List-Unsubscribe=One-Click
X-Ip-Auth: cb3-702213c020075b15efb42a192acd1c7d5bbfd0ebe85a47718a41b-e919747ecc71
From: =?UTF-8?B?5qCq5byP5Lya56S+SyBWaWxsYWdl?= <info@kvillage-school.jp>
To: b43-dev@lists.infradead.org
Subject: =?UTF-8?B?6Z+T5Zu96Kqe5pWZ5a6k44Gu44Kq44O844OK44O8?=
 =?UTF-8?B?5Yuf6ZuG?=
Message-ID: <44Dsnmhu7E4lkIftWKRgYB-1796872313471@kvillage-school.jp>
Date: Thu, 10 Dec 2026 03:11:53 +0000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_234521_164736_0047342F 
X-CRM114-Status: UNSURE (   1.12  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 2.2 (++)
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
X-Spam-Status: No, score=0.7 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

44CACuOAgOOBiuS4luipseOBq+OBquOCiuOBvuOBmeOAggrjgIAK44CA5paw44Gf44Gq5LqL5qWt
5bGV6ZaL44KS44GK6ICD44GI44Gu57WM5Za26ICF5qeY44G4CgrjgIDjgIzluILloLTjga/mgKXm
iJDplbfDl+WwkeertuWQiMOX5LiK5aC05LyB5qWt44GM6YGL5Za244CNM+aLjeWtkOaPg+OBo+OB
nwogIOmfk+WbveiqnuaVmeWupOOBruODleODqeODs+ODgeODo+OCpOOCuuiqrOaYjuS8muOCkuOB
lOahiOWGheeUs+OBl+S4iuOBkuOBvuOBmeOAggoK4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSBCuOAgOOCquODs+OD
qeOCpOODs+mWi+WCrArjgIDjgIDjgIAxMuaciDI35pel77yI5pel77yJMTQ6MDDvvZ4xNTowMAoK
44CA4peG44CA6Z+T5Zu96Kqe44OW44O844Og44KS5ZGz5pa544Gr44CB5YWI6KGM6ICF5Yip55uK
44Go5a6J5a6a5Y+O55uK44KSCuOAgArjgIDjgIDjgIDml6XmnKzmnIDlpKfntJrjga7pn5Plm73o
qp7jgrnjgq/jg7zjg6sK44CA44CA44CA4oCdSyBWaWxsYWdlIOmfk+WbveiqnuKAnQoKCuOAgOKA
u+OAgOOCquODvOODiuODvOanmOOBq+mfk+WbveiqnuOChOalreeVjOefpeitmOOBquOBqeOBr+S4
jeimgeOBpwrjgIDjgIDjgIDmnKrntYzpqJPjgYvjgonplovmpa3jgZnjgovjgZPjgajjgYzjgafj
gY3jgb7jgZnjgIIKCgrjgIDil4bjgIDjgrvjg5/jg4rjg7zjga7oppbogbTkuojntITjga/jgZPj
gaHjgokK44CA44CA44CAaHR0cHM6Ly9rLXZpbGxhZ2UtbGVzc29uLmpwL3NlbWluYXIvCgrilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIEK44CACuOAgOmfk+WbveiqnuOBruWtpue/kualreeVjOOBr+OAgUstUE9Q44O7
6Z+T5Zu944OJ44Op44Oe5Lq65rCX44Gu5b2x6Z+/44GnCuOAgOaApeaIkOmVt+OBl+OBpuOBhOOB
vuOBmeOAggoK44CA44Gd44Gu5Lit44Gn44KCSyBWaWxsYWdl6Z+T5Zu96Kqe44Gv44CBCuOAgOad
seiovOODl+ODqeOCpOODoOS4iuWgtOS8gealreOCsOODq+ODvOODl+OBruODluODqeODs+ODieWK
m+OBqOmbhuWuouWKm+OCkuiDjOaZr+OBq+OAgQoK44CA55Sf5b6S5pWwMTUsMDAw5Lq644O75pyI
6ZaT44Gu5ZWP5ZCI44Gb5pWwMSw1MDDku7bjgpLotoXjgYjjgosK44CA5pel5pys5pyA5aSn44Gu
6Z+T5Zu96Kqe5pWZ5a6k44Gn44GZ44CCCuOAgArjgIAyNOW5tDXmnIjjgb7jgafjgavplovmoKHj
gZfjgZ/jgIHnm7TllrbjgZnjgosxOeagoeiIjuOBp+OBr+m7kuWtl+WMluOCkumBlOaIkOOBl+OA
gQrjgIDlho3nj77mgKfjga7pq5jjgYTlronlrprjgZfjgZ/jg5Pjgrjjg43jgrnjg6Ljg4fjg6vj
ga7mp4vnr4njgavmiJDlip/jgZfjgb7jgZfjgZ/jgIIK44CACuOAgOOBneOBl+OBpuOAgeOBk+OB
ruOCv+OCpOODn+ODs+OCsOOBp+ODnuODvOOCseODg+ODiOOCt+OCp+OCouOCkuS4gOawl+OBq+aL
oeWkp+OBl+OBpgrjgIDnq7blkIjku5bnpL7jgpLlnKflgJLjgZnjgovntYzmuIjmgKfjgpLjgoLj
gaTkuovmpa3jgbjjgajmiJDplbfjgZXjgZvjgovjgbnjgY/jgIEKCuOAgOODleODqeODs+ODgeOD
o+OCpOOCuuWKoOebn+W6l+OCkuWLn+mbhuOBmeOCi+mBi+OBs+OBqOOBquOCiuOBvuOBl+OBn+OA
ggrjgIDpn5Plm73oqp7jgrPjg5/jg6Xjg4vjg4bjgqPjgpLjgZHjgpPlvJXjgZnjgovnp4HjgZ/j
gaHjgajjgIEK44CA5LqL5qWt44Gu5ouh5aSn44KS5YWx5Ym144GX44Gm44GE44GN44G+44Gb44KT
44GL77yfCuOAgArjgIDku4rjgZPjga7jgr/jgqTjg5/jg7PjgrDjgafjga7liqDnm5/jga/jgIEK
44CA5LuW44Gr44Gv44Gq44GE54m55Yil44Gq5oiQ6ZW35qmf5Lya44KS5b6X44KJ44KM44KL44OB
44Oj44Oz44K544Gn44GZ44CCCgrjgIDmlrDopo/kuovmpa3jgpLjgYrogIPjgYjjgafjgZfjgZ/j
gonjgZzjgbLjgIHjgZToppbogbTjgY/jgaDjgZXjgYTjgIIKCgrilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIEK5pys44Oh44O844Or44GM5LiN6KaB44Gu5pa544Gr44Gv5aSn5aSJ5aSx56S844GX
44G+44GX44Gf44CCCuS7iuW+jOOBlOahiOWGheOBjOS4jeimgeOBqumam+OBr+OAgeS4i+iomFVS
TOOBq+OBpuOCiOOCiuaJi+e2muOBjeOCkuaJv+OBo+OBpuOBhOOBvuOBmeOAggpodHRwczovL2st
dmlsbGFnZS1sZXNzb24uanAvbWFpbC8K4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSBCuagquW8
j+S8muekviBLIFZpbGxhZ2UK5p2x5Lqs6YO95paw5a6/5Yy66KW/5paw5a6/Mi00LTEg5paw5a6/
TlPjg5Pjg6s3RgrilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmI0My1kZXYgbWFpbGluZyBsaXN0CmI0My1k
ZXZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2I0My1kZXYK
