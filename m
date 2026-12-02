Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC7F606A322
	for <b43-dev@archiver.kernel.org>; Wed,  2 Dec 2026 01:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MwUKkIsQ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=trust.mailmsg.net header.i=@trust.mailmsg.net header.a=rsa-sha256 header.s=tps-dkim header.b=ggZb8OiB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Date:Message-ID:Subject:To:From:
	List-Unsubscribe-Post:MIME-Version:Reply-To:Cc:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Owner;
	bh=QkE5o45N26y3vhV2ESpgjaKfOonY5TJh3hHsEcnYGDE=; b=MwUKkIsQsmQWxjsJpFGMQzbEWL
	rwTxfvuspql3cpcYSWST6M21yVzsglAT70L+uLueOHHy5sVv7IlSBncFMQhfjl/JwDuSYIj47xzLB
	c+oyuwOqjLGwTVrwi1ahrDM3xWAAvxDmjA2gB2oh13vCp2yRw+K5QMp32xF05f/cIbAD92DKOEsuk
	42TZpI+DaQGzPnhAO9cS00x8Q5Er8ymBCkQAAvLi0tlklx6qRsShKKg5QGqGoRbn9W/1fEMIvxcJB
	KhAD12yEF9XKTKfpvmm3/BintZOAShdQ+utwgqYxIb7uVB1sTZgTg3860YF+3onvzfwtNB2uok3RV
	X28tqGCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZ4s-00000009rzK-2ukK;
	Wed, 02 Dec 2026 01:24:10 +0000
Received: from blh4.eipalloc-0f7f6f5e6a725325f.mailmsg.net ([176.34.35.251])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZ4m-00000009ryn-2JEa
	for b43-dev@lists.infradead.org;
	Wed, 02 Dec 2026 01:24:06 +0000
Received: by blh4.eipalloc-0f7f6f5e6a725325f.mailmsg.net (ESMTPstandard, from userid 0)
	id 4jfKm11V4kz1L; Wed,  2 Dec 2026 01:24:01 +0000 (UTC)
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
 q=dns/txt; s=tps-dkim; t=1796169822; x=1796198622;
 bh=6z+b802Bf4Tfv479IVh0m7JrfD56jcZrwWhAAJyJGlc=;
 b=ggZb8OiBwYQzKHpZ6hym8jbGLE5bgr3FuCOw0G9IOos9bQ6krPkbFi/Be3bhMXwIGB4Rv8pJN
 ubnoPg0Iq0+IVhkaqRvH/O06o4bF0zChI32f7Y5xHrJWIJz4/1SuxiaSNCjQBVQjKw78ohbW7lG
 YW0L6BQBoCn0p8i72nQ/UmwvgbBv2sPqGpXj0ORItuoTYSG1k5P8Ys0v+8w8Hm9UWhrQVgYdm4X
 /106qFHJRDG1hEnsqAp/RlvLSSSS0P1N2d90QD7dr13Lv1ch4bWmaFfwcpAUw0AWLqZnNHNxgKN
 1GMHzsUI8EuaCVdV7ZiMCvMBWlakbgbPl6/7XiJhlYYw==
X-Listid: Publication-a9b3a66d55024042ade06f37418ed2a0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
List-Unsubscribe-Post: List-Unsubscribe=One-Click
X-Ip-Auth: cb3-702213c020075b15efb42a192acd1c7d5bbfd0ebe85a47718a41b-e919747ecc71
From: =?UTF-8?B?5bCx5Yq056e76KGM5pSv5o+05LqL5qWtIOiqrA==?=
 =?UTF-8?B?5piO5Lya?= <info@fc-seminar-online.jp>
To: b43-dev@lists.infradead.org
Subject: =?UTF-8?B?6Zqc5a6z6ICF44Gu5bCx5Yq044KS5pSv5o+044CC?=
 =?UTF-8?B?5paw6KaP6ZaL5qWt44OR44O844OI44OK44O85Yuf?= =?UTF-8?B?6ZuG?=
Message-ID: <4LilwObXC0JqXp8oE8L1ut-1796169784946@fc-seminar-online.jp>
Date: Wed, 02 Dec 2026 00:03:04 +0000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_172404_695929_B97F341F 
X-CRM114-Status: UNSURE (   2.17  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.3 (/)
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
X-Spam-Status: No, score=0.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNWANTED_LANGUAGE_BODY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

44CACuOAgOW6leWgheOBhOekvuS8mumcgOimgeOBqOOAgeWFrOeahOe1puS7mOOBq+WfuuOBpeOB
jwrjgIDlronlrprnmoTlj47nm4rjg6Ljg4fjg6vjgpLjgoLjgaQK44CACuOAgOWOmuWKtOecgeio
seiqjeWPryDjgIzlsLHlirTnp7vooYzmlK/mj7TjgI3kuovmpa3jga4K44CA5paw6KaP6ZaL5qWt
44OR44O844OI44OK44O844KS5Yuf6ZuG44GX44Gm44GE44G+44GZ44CCCuOAgArjgIAK44CA4peH
77yR44Ko44Oq44Ki77yR5LyB5qWt5qeY6ZmQ5a6a44Gu44Ko44Oq44Ki44OR44O844OI44OK44O8
5Yi244Go44Gq44KK44G+44GZ4peHCgrjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDjgIDj
gJzli5/pm4bjgqjjg6rjgqLjgJwK44CA44CA44CA5YyX5rW36YGT77yP6Z2S5qOu55yM77yP5bKp
5omL55yM77yP5a6u5Z+O55yM77yP56eL55Sw55yM77yP5bGx5b2i55yM77yP56aP5bO255yMCuOA
gOOAgOOAgOiMqOWfjuecjO+8j+agg+acqOecjO+8j+e+pOmmrOecjO+8j+WfvOeOieecjO+8j+WN
g+iRieecjO+8j+adseS6rOmDve+8j+elnuWliOW3nQoK44CA44CA44CA5paw5r2f55yM77yP5a+M
5bGx55yM77yP55+z5bed55yM77yP56aP5LqV55yM77yP5bGx5qKo55yM77yP6ZW36YeO55yM77yP
6Z2Z5bKh55yM77yP5oSb55+l55yMCgrjgIDjgIDjgIDkuInph43nnIzvvI/mu4vos4DnnIzvvI/k
uqzpg73lupzvvI/lpKfpmKrlupzvvI/lhbXluqvnnIzvvI/lkozmrYzlsbEK44CA44CA44CA6bOl
5Y+W55yM77yP5bO25qC555yM77yP5bKh5bGx55yM77yP5bqD5bO255yM77yP5bGx5Y+j55yMCgrj
gIDjgIDjgIDlvrPls7bnnIzvvI/pppnlt53nnIzvvI/mhJvlqpvnnIzvvI/pq5jnn6XnnIwK44CA
44CA44CA56aP5bKh55yM77yP5L2Q6LOA55yM77yP6ZW35bSO55yM77yP54aK5pys55yM77yP5aSn
5YiG55yM77yP5a6u5bSO55yM77yP6bm/5YWQ5bO277yP5rKW57iE55yMCuOAgArilI/ilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIEK4pSDIOWOmuWKtOecgeioseiqjeWPr+S6i+alreOAgO+8oDEy
LzExKOmHkSkgWm9vbemWi+WCrArilJfilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEK44CACuOA
gOOAgOOAgOOAgOOAgCAgICDiiJLjgIDvvJHjgqjjg6rjgqLvvJHkvIHmpa0g6ZmQ5a6a44CA4oiS
CuOAgArjgIDjgIDjgIDjgIDjgIDjgIDlpKfkurrjga7nmbrpgZTpmpzlrrPjga7lg43jgY/jgpLm
lK/mj7TjgZnjgosK44CAIOWwseWKtOenu+ihjOaUr+aPtOS6i+alreOAjOODh+OCo+ODvOOCreOD
o+ODquOCoiBJVOOCqOOCreOCueODkeODvOODiOOAjQrjgIAK44CA44CA44CA44CA44CA44CAIOaW
sOimj+mWi+alreODkeODvOODiOODiuODvOWLn+mbhuiqrOaYjuS8mgrjgIDjgIDjgIDjgIDjgIBo
dHRwczovL2RlY29ib2NvLWZjLmpwL2RjYXJlZXItaXQvCgrjgIDjgIDjgIDjgIDjgIDjgIDjgIDj
gIAg44CA44CA4oCVIOaPkOS+myDigJUK44CA44CA44CA44CA44CA44CAIOOAgOODh+OCs+ODnOOC
s+ODmeODvOOCueagquW8j+S8muekvgrjgIAKLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQrjgIAK44CACuOAgOOBhOOBpOOCguOBiuS4luip
seOBq+OBquOCiuOBvuOBmeOAggrjgIDjgIAK44CA5Y6a5Yq055yB6KqN5Y+v44Gu44CM5bCx5Yq0
56e76KGM5pSv5o+05LqL5qWt44CN44GuCuOAgOaWsOimj+mWi+alreODkeODvOODiOODiuODvOOC
kuWLn+mbhuOBmeOCiwrjgIAK44CA44Kq44Oz44Op44Kk44Oz6Kqs5piO5Lya44Gu44GU5qGI5YaF
44Gr44Gk44GN44GU6YCj57Wh5beu44GX5LiK44GS44G+44GX44Gf44CCCuOAgArjgIAK44CA5pys
5LqL5qWt44Gv44CB5YWs55qE57Wm5LuY44Gr5Z+644Gl44GP5a6J5a6a55qE44Gq5Y+O55uK44Oi
44OH44Or44GoCuOAgOekvuS8mumcgOimgeOBruaLoeWkp+OBqOWItuW6puOBruaUr+OBiOOBq+OC
iOOCiuOAgQrjgIDmma/msJflpInli5Xjga7lvbHpn7/jgpLlj5fjgZHjgavjgY/jgYTjgajjgZXj
gozjgabjgYTjgb7jgZnjgIIK44CACuOAgArjgIDnibnliKXjgarmpa3nlYzntYzpqJPjga/kuI3o
poHjgafjgIHmnKrntYzpqJPjgYvjgonjgafjgoLlronlv4PjgZfjgaYK44CA44K544K/44O844OI
44GE44Gf44Gg44GR44KL44K144Od44O844OI5L2T5Yi244KS44GU55So5oSP44GX44Gm44GK44KK
44G+44GZ44CCCgrjgIDoqbPntLDjga/jgZPjgaHjgonvvJ7jgIBodHRwczovL2RlY29ib2NvLWZj
LmpwL2RjYXJlZXItaXQvCuOAgArjgIAK44CA5Lit6ZW35pyf44Gn6IWw44KS5o2u44GI44Gm5Y+W
44KK57WE44KB44KL44CB5paw44Gf44Gq44OT44K444ON44K544KS44GK5o6i44GX44Gu5pa544Gv
CuOAgOOBnOOBsuOBk+OBruapn+S8muOBq+OCquODs+ODqeOCpOODs+iqrOaYjuS8muOCkuOBlOim
luiBtOOBj+OBoOOBleOBhOOAggrjgIAK4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB4pSB
4pSBCuOAgOWwseWKtOenu+ihjOaUr+aPtOS6i+alreOAgEZD6Kqs5piO5Lya5LqL5YuZ5bGACuOA
gOmbu+ipse+8mjAxMjAtODg5LTg1OQrjgIDkvY/miYDvvJrmnbHkuqzpg73kuK3lpK7ljLrpioDl
uqc3LTEzLTYK4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV
4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCVCuOAgOacrOODoeOD
vOODq+OBruOBlOS4jeimgeOBquaWueOBq+OBr+Wkp+WkieOBlOi/t+aDkeOCkuOBiuOBi+OBkeOB
hOOBn+OBl+OBvuOBl+OBn+OAggrjgIDkuIvoqJjjgqLjg4njg6zjgrnjgojjgorjgIHjgYrmiYvn
tprjgY3jgpLjgYrpoZjjgYTjgYTjgZ/jgZfjgb7jgZnjgIIK44CA4pSX44CAaHR0cHM6Ly9kZWNv
Ym9jby1mYy5qcC9tYWlsLwrilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYjQzLWRldiBtYWls
aW5nIGxpc3QKYjQzLWRldkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vYjQzLWRldgo=
