Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED92606A333
	for <b43-dev@archiver.kernel.org>; Wed, 23 Dec 2026 01:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aNCMlx1K;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=e-lead.jp header.i=@e-lead.jp header.a=rsa-sha256 header.s=lite-227d54820e8da5bf header.b=AWRAre+A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n74aOpkL3XD7NM0EHyuCJOh9yDXFart26oyTYDYQ1mY=; b=aNCMlx1Krpfr/wl3Jiv9Ak/iaB
	vke1dGBCd4kqOuWzL6962dA+w+R/eSrFaYQzjYUfW9XxCcnmcdFoKI1O9B51DW5S8aoGU+0eF5n2f
	KmICQy+0zgfaxVx35dAwzFhBc1xejgumS9c5dVGAaRKxA2Vk4mjPdEjgY4ThI0Y3zkWQH+4759AwU
	2dXtLz6fqpg6GH2Cal2MQhSxNHBfO6plOIiyBejXnfkZxsCIGbx+4KFNzrmX7VciZlqPU1Oe7cMwz
	xRNOETOYsrk2RksyO+01FbgxuHv0Kkw171NW3ao5FA1dzeKaxxMiE45s0rQGkaxwHmIVKYrnU7ZpW
	ERkqCANg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBGC-0000000Bven-2lbV;
	Wed, 23 Dec 2026 01:35:20 +0000
Received: from b33101.repica.jp ([182.236.75.102])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBFz-0000000Bve7-3SZp
	for b43-dev@lists.infradead.org;
	Wed, 23 Dec 2026 01:35:10 +0000
Received: from localhost (HELO) (127.0.0.1)
  by b331.repica.jp with ESMTP; Wed, 23 Dec 2026 10:35:02 +0900
Received: from return.lite.a-message.net (ec2-35-75-13-146.ap-northeast-1.compute.amazonaws.com [35.75.13.146])
	by b331.repica.jp (Postfix) with ESMTPSA id A907D10347A7
	for <b43-dev@lists.infradead.org>; Wed, 23 Dec 2026 10:35:02 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=e-lead.jp;
 h=Content-Transfer-Encoding: Content-Type: MIME-Version: Message-ID: Date:
 Subject: To: From: from: to: subject: date: message-id: reply-to:
 reply-to: mime-version: content-type: content-transfer-encoding;
 q=dns/txt; s=lite-227d54820e8da5bf; t=1797989702;
 bh=kn3642mjwbEU2GD35TVJrsUvK+kFaiFvNNY2XiL3Sl4=;
 b=AWRAre+Ah2s4Ovh+93Dk9zh5M/4JXhdrQ2HeOBiwaMKHuOiddh2dcZDWl7xaPm8rmI0iF7MfI
 tpQBxaSca7zV/yLA2BZCYMXMtVlT6nOxPHcpJJ9LqQA4jCQmXU4xVjQL3hWX9Omg/1u+EhtJL5r
 SEr99NiylnQXAE9ivzlRqpJn7ga/xcfVDYwIP6gS+O/u/wPn8j+1rnAKrwW+JMm2ArOQ4FKkQj2
 7Vbht62LyCxigGn8TuncDZancP+8UybHbaVS/aekLesYEK9XOJTef/BRIMZJYpAIdyd2c4/iu+F
 WIG0SLhrRWuwWrG6oex2vNcLL6C1YSxtRZBYiVK8XgKQ==
From: =?UTF-8?B?55+z5baLIOe0l+Wtow==?= <info@e-lead.jp>
To: b43-dev@lists.infradead.org
Subject: =?UTF-8?B?44OV44Op44Oz44OB44Oj44Kk44K66YG444Gz44Gu44CM54mp5beu44GX44CN?=
Date: Wed, 23 Dec 2026 01:35:02 +0000
Message-ID: <10bf06c4-6769-46f5-998e-08a84a2f0d1f@return.lite.a-message.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-SE-HID: b331.repica.jp.1797989702808030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_173508_541732_2DD7F0BB 
X-CRM114-Status: UNSURE (   2.17  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	UNWANTED_LANGUAGE_BODY autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

44CACuOAgArjgIDjgZPjgozjgYvjgolGQ+OCkuaknOiojuOBmeOCi+e1jOWWtuiAheODu+aWsOim
j+S6i+alreOBruaLheW9k+iAheOBruaWueOBuAoK44CA44GK5LiW6Kmx44Gr44Gq44KK44G+44GZ
44CCCuOAgOODleODqeODs+ODgeODo+OCpOOCuuavlOi8g+OCu+ODn+ODiuODvOS6i+WLmeWxgOOB
p+OBmeOAggoK44CA5bCG5p2l44Gu5paw6KaP5LqL5qWt44Gu6YG45oqe6IKi44Go44GX44GmCuOA
gOODleODqeODs+ODgeODo+OCpOOCuu+8iEZD77yJ44KS6ICD44GI44Gf44GT44Go44Gv44GC44KK
44G+44Gb44KT44GL44CCCgrjgIDos4fmlpnjgpLlj5bjgorlr4TjgZvjgIHmnKzpg6jjga7oqbHj
goLogZ7jgYTjgZ/jgIJBSeOBq+OCguiBnuOBhOOBpuOBv+OBn+OAggoK44CA44Gd44KM44Gn44KC
44CM57WQ5bGA44CB44Gp44GT44G+44Gn5L+h44GY44Gm44KI44GE44Gu44GL44CN44GM5q6L44KL
44CCCuOAgEZD44KS5qSc6KiO44GV44KM44KL5pa544GL44KJ44CB44KI44GP5Ly644GG44GK5oKp
44G/44Gn44GZ44CCCgrjgIDjgZ3jgpPjgarmlrnlkJHjgZHjgavjgIHliKTmlq3ou7jjgpLmjIHj
gaHluLDjgaPjgabjgYTjgZ/jgaDjgY8K44CA54Sh5paZ44Kq44Oz44Op44Kk44Oz44K744Of44OK
44O844KS6ZaL5YKs44GZ44KL6YGL44Gz44Go44Gq44KK44G+44GX44Gf44CCCgrilIHilIHilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEK44CA44OV
44Op44Oz44OB44Oj44Kk44K644Gu6YG444Gz5pa544K744Of44OK44O8CuOAgOKAlSBGQ+OBruWf
uuekjuOAgealreeoruOChOacrOmDqOmBuOOBs+OBruimi+alteOCgeaWuQoK44CA4pa8IOOBlOim
luiBtOOBr+OBk+OBoeOCiQrjgIBodHRwczovL3dhbS1lZHUtZmMuanAvZnJhbmNoaXNlLwrilIHi
lIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIHilIEK
CuOAgOaXpeaZgu+8mjEvMjfvvIjmsLTvvIkxNDowMC0xNTowMArjgIDlvaLlvI/vvJpaT09N6ZaL
5YKsCuOAgOiyu+eUqO+8muS4jeimgeOBp+OBmQoKCuOAgOKWoCDlvZPml6XjgYrkvJ3jgYjjgZnj
gos044Gk44GT44GoCuOAgOODu0ZD44OT44K444ON44K544Gu5Z+656SO55+l6K2YCuOAgOODu+al
reeoruOCkuavlOOBueOCizXjgaTjga7nianlt67jgZcK44CA44O744OI44Op44OW44Or44KS6Ziy
44GQ5pys6YOo44G444Gu6LOq5ZWPCuOAgOODu+OBp+OBr+OAgeWtpue/kuWhvkZD44Gv44Gp44GG
44Gq44Gu44GL77yfCgrjgIDilqAg5Y+C5Yqg6ICF54m55YW4CuOAgOODu+alreeorumBuOOBs+OB
rueJqeW3ruOBlwrjgIDjg7vmnKzpg6jjgbjjga7os6rllY/pm4YKCuOAgDYw5YiG44Gn44CB44CM
44Gp44GT44Gr5Yqg55uf44GZ44KL44GL44CN44KS6ICD44GI44KL5YmN44Gu5Zyf5Y+w44GM5pW0
44GE44G+44GZ44CCCgrjgIBGQ+OBr+WKoOebn+OBmeOCi+WJjeOBq+OAgeWLneiyoOOBjOOBu+OB
vOaxuuOBvuOCiuOBvuOBmeOAggrjgIDmsbrjgoHmiYvjga/jgIzjganjga7mpa3nqK7jgpLpgbjj
gbbjgYvjgI3jgajjgIzjganjga7mnKzpg6jjgpLpgbjjgbbjgYvjgI3jgIIKCuOAgOWkp+WIh+OB
quOBruOBr+OBk+OBrjLjgaTjgpLjgIHmnKzpg6jjga7oqqzmmI7jgaDjgZHjgavpoLzjgonjgZoK
44CA44GU6Ieq6Lqr44Gu54mp5beu44GX44Gn5q+U6LyD5qSc6KiO44Gn44GN44KL44GL44Gp44GG
44GL44Gn44GZ44CCCgrjgIDmnJ/plpPpmZDlrprjgafjga7plovlgqzjgafjgZnjgILjgZzjgbLj
gZToppbogbTjgY/jgaDjgZXjgYTjgIIKCuKAleKAleKAleKAleKAleKAleKAleKAleKAleKAleKA
leKAleKAleKAleKAleKAleKAleKAleKAleKAleKAleKAleKAleKAleKAleKAleKAleKAlQrjgIDj
g5Xjg6njg7Pjg4Hjg6PjgqTjgrrmr5TovIPjgrvjg5/jg4rjg7zkuovli5nlsYAK44CA44CSMTA0
LTAwNjEg5p2x5Lqs6YO95Lit5aSu5Yy66YqA5bqnN+S4geebrjEz55WqNuWPtwrjgIBURUzvvJow
MTIwLTg4OS04NTkKCuOAgOacrOODoeODvOODq+OBrumFjeS/oeOCkuW4jOacm+OBleOCjOOBquOB
hOWgtOWQiOOBr+OAgeOBk+OBoeOCieOBi+OCieOBiuaJi+e2muOBjeOBj+OBoOOBleOBhOOAggrj
gIBodHRwczovL3dhbS1lZHUtZmMuanAvbWFpbC8K4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV
4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV4oCV
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmI0My1kZXYg
bWFpbGluZyBsaXN0CmI0My1kZXZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2I0My1kZXYK
