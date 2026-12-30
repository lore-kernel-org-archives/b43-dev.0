Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE7C606A31F
	for <b43-dev@archiver.kernel.org>; Wed, 30 Dec 2026 03:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o9G1QH8G;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=segob.gob.mx header.i=@segob.gob.mx header.a=rsa-sha256 header.s=TM-DKIM-20210529143418 header.b=Zh2G37LL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:
	Subject:To:From:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NQk55M00aPW6ZD5eB2+2CMVHlXur/5pA+HcFmOKdOsw=; b=o9G1QH8G/BG59gbROqxFZGybkh
	6j6Hu/bGSugewPpSHvdUGJbMkaMD/HmryDnYzpfmD6aLkjuAaI3sVoLDBpHYGdqC1H4Do7em3KH0C
	AFVbf/rlT7tquanDPf+BoDcqdTPF1azS5SWyc+k3tNpfI40ExypuKG0SqpNgPZS1VW6Cw1CyUkQn6
	n2iCT/Mok9I+1emD2HoArf2JDx05xGbXtEL09/Tb2bxTOLsjtE3ljMW4D8Jyb5cfVqCqUCi1BfwCO
	9GRj2AGMwwo3M4UNHzovbVDhWcRIo/9uHzhX0pQDArVUxaKo1bsStlGmtuDY2gaSsS7ZbrwXlL7t7
	MWsr0tBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xik8Y-00000004yws-1ls6;
	Wed, 30 Dec 2026 03:14:02 +0000
Received: from repost01.tmes.trendmicro.com ([18.208.22.158])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xik8R-00000004yvU-2UdA
	for b43-dev@lists.infradead.org;
	Wed, 30 Dec 2026 03:13:58 +0000
Received: from 187.218.29.253_.trendmicro.com (unknown [192.168.173.132])
	by repost01.tmes.trendmicro.com (Postfix) with SMTP id 27284C0002BB
	for <b43-dev@lists.infradead.org>; Wed, 30 Dec 2026 03:13:53 +0000 (UTC)
X-TM-MAIL-RECEIVED-TIME: 1798600429.758000
X-TM-MAIL-UUID: 7b80c18a-4d5a-4963-b4ab-f64f64d90436
Received: from correoweb.segob.gob.mx (unknown [187.218.29.253])
	by repre01.tmes.trendmicro.com (Trend Micro Email Security) with ESMTPS id B92E7C00042D
	for <b43-dev@lists.infradead.org>; Wed, 30 Dec 2026 03:13:49 +0000 (UTC)
Received: from SGCEI-MBX01.secgob.gob.mx (10.2.56.20) by
 SGCEI-MBX02.secgob.gob.mx (10.2.56.21) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1748.39; Tue, 29 Dec 2026 20:05:48 -0600
Received: from [10.0.10.83] (10.2.56.14) by correoweb.segob.gob.mx
 (10.2.56.20) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Tue, 29 Dec 2026 20:05:48 -0600
From: Sarah Lancashire <www@segob.gob.mx>
To: <b43-dev@lists.infradead.org>
Subject: =?utf-8?b?4KS14KS/4KS34KSvOiDgpIbgpKrgpJXgpYsg4KSt4KWB4KSX4KSk4KS+?=
 =?utf-8?b?4KSoIOCkleClhyDgpLjgpILgpKzgpILgpKcg4KSu4KWH4KSCLCDgpLXgpL/gpLU=?=
 =?utf-8?b?4KSw4KSjIOCkleClhyDgpLLgpL/gpI8g4KSJ4KSk4KWN4KSk4KSwIOCkpuClhw==?=
 =?utf-8?b?4KSC4KWk?=
Date: Wed, 30 Dec 2026 03:05:51 +0100
Message-ID: <179859635129.1124.10749551297360511236@segob.gob.mx>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-TM-AS-ERS: 187.218.29.253-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30412.004
X-TMASE-Result: 10-3.176300-4.500000
X-TMASE-MatchedRID: NdUk2cVEpTYUBk6bcjLh2tVqhd6k0DmdyfjF8MS6pxVBRmUI+A4g/LWL
	IdIxkpCPsmznRYeE6hqNfczRoWaFQ7hhbcg8GUOa0Gn0wMvcnm9WPx536TZMQP05USGGnYJJ+cK
	0urbXUvViyuQOZndK/eaOLqeqLSisrIb1ErZspKx3m+zkUX5nnC77SjLif/8NnUMd2b0ZX2VhPh
	Lr6FkJ2A==
X-TMASE-XGENCLOUD: 3fa65b36-1549-45af-91c6-3993f253127c-0-0-200-0
X-TM-Deliver-Signature: 39EB1EB2E51B470B908ED0B85B31328A
X-TM-Addin-Auth: eaTN+XEpIvCvc8kh1IqeseBQ8GzYBF7yJf/swjyJNEZa28eReKxV3PeSvEr
	FqAgxn6z/UcXUK+AaI1bn/3eKP7KV+Q1BksVYn4BrQ2aLs6L3ZWzcDKvYNb9m96gBiTNYsGcyxN
	xsugw9ZBsmAL+PSrJ2oaOJbWG5McAlxu5CD9p9f9uGwPcKW9OkMMlWvFEgyomN8wt7nI4yxy/cN
	KK9HplASqypT/u09RhE366oo6s1Kqxw5X1u5HIgFRq/ud4bWIG54tmCSULWi/l9Gsa4xmzD9Y+r
	9Fu8ShS9PripH+Ocuz9F0CSVIY1hMdsiEQ+/.cHCTzIfXbjs+onAEsOHiClDnYMh8RT6NubdWVh
	hscvapnQeCucBG2rQab9qkfWcdOr25E/h55pgWvKO770kjrdQgrngNbpCymxGAUZ7VpW/x84HDA
	WuuOnvej4Vw2jOAKm1OJ7/fjPp8qT4qwFtKFD4wE6icvzmtW+0f2LKNmjWRNVY8/y88jp+HKvYI
	vj7iLtBGewthbznXK84dFU3KGMdRpRvqccv1UQQhWmpfo5tpQhG/nx7bIbFwbnAJZv9Lv7kHr5V
	pe6bkMOMri6Etg36ozY4fgLlX6J63ukXJa5PfawIt3lMbfOLOZxym9WrpVOfkuHNskaQEKoEDow
	/8AA==
X-TM-Addin-ProductCode: EMS
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=segob.gob.mx;
	s=TM-DKIM-20210529143418; t=1798600432;
	bh=Mj/DakdU0ezb6sU/1T84a3CHrnDLvDKALTKRZpb23Iw=; l=2748;
	h=From:To:Date;
	b=Zh2G37LLH0G4I8VAd1E7ZT0ZYXcLS7NDqniOOkOCnXaVBdga0pnxnS0e8V4BG222A
	 baQUNsaadIQPVpY3QTtZr4m+mHcdeKMdDBtWliVJQ6URx4Ez4UmyRJOs+eMg0gGlJ8
	 mETWSk3ronZStKVZJzezgNTn39Int63LQIpgNjkt0GEOjT3yGimPissH7IzvxAaElZ
	 XdGN0SXBWJyHk6bF2Sf3fo7mevw1PHTD65JaA/1Tb2jTH3iwV+i0FIxteNoP6diM9C
	 US3JCFRVYhy0l8p7A/X2LJ1UdztbRAK5q8CPozOzJ8KWe9U37OU0hz1ZA71Q8bSxva
	 M7c56AaFSPfYQ==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_191355_845914_2DD4D9FE 
X-CRM114-Status: UNSURE (   1.94  )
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
Reply-To: Sarah Lancashire <carlocasa@i-ken.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "b43-dev" <b43-dev-bounces@lists.infradead.org>
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	LOTS_OF_MONEY,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

4KS14KS/4KS34KSvOiDgpIbgpKrgpJXgpYsg4KSt4KWB4KSX4KSk4KS+4KSoIOCkleClhyDgpLjg
pILgpKzgpILgpKcg4KSu4KWH4KSCLCDgpLXgpL/gpLXgpLDgpKMg4KSV4KWHIOCksuCkv+CkjyDg
pIngpKTgpY3gpKTgpLAg4KSm4KWH4KSC4KWkCgrgpLDgpYfgpKvgpLDgpYfgpILgpLgg4KSo4KSC
4KSs4KSwOiBDUC9XQi1GUi8yMC1FVTgKCuCkuOClgeCkquCljeCksOCkreCkvuCkpCwKCuCkueCk
ruClh+CkgiDgpKrgpJXgpY3gpJXgpL4g4KSo4KS54KWA4KSCIOCkquCkpOCkviDgpJXgpL8g4KSG
4KSq4KSV4KWLIOCkueCkruCkvuCksOCkviDgpKrgpL/gpJvgpLLgpL4g4KSF4KSC4KSX4KWN4KSw
4KWH4KSc4KS84KWAIOCkuOCkguCkpuClh+CktiDgpK7gpL/gpLLgpL4g4KSv4KS+IOCkqOCkueCl
gOCkgiwg4KSy4KWH4KSV4KS/4KSoIOCkueCkriDgpIfgpLgg4KSu4KS+4KSn4KWN4KSv4KSuIOCk
uOClhyDgpIbgpKrgpJXgpYsg4KSs4KSn4KS+4KSIIOCkpuClh+CkqOCkviDgpJrgpL7gpLngpKTg
pYcg4KS54KWI4KSCIOCklOCksCDgpLjgpYLgpJrgpL/gpKQg4KSV4KSw4KSo4KS+IOCkmuCkvuCk
ueCkpOClhyDgpLngpYjgpIIg4KSV4KS/IOCkteCkv+CkreCkv+CkqOCljeCkqCDgpLjgpILgpJfg
pKDgpKjgpYvgpIIg4KSU4KSwIOCkteCkv+CkpOCljeCkpOClgOCkryDgpLjgpILgpLjgpY3gpKXg
pL7gpKjgpYvgpIIg4KSu4KWH4KSCIOCkruCljOCknOClguCkpiDgpLjgpK3gpYAg4KSy4KS+4KS1
4KS+4KSw4KS/4KS4IOCkq+CkguCkoeCli+CkgiDgpJXgpYAg4KSX4KS54KSoIOCkuOCkruClgOCk
leCljeCkt+CkviDgpJTgpLAg4KSv4KWC4KSw4KWL4KSq4KWA4KSvIOCkuOCkguCkmCAoRXVyb3Bl
YW4gVW5pb24pIOCkleClhyDgpJHgpKHgpL/gpJ/gpLAg4KSV4KWAIOCkruClguCksuCljeCkr+Ck
vuCkguCkleCkqCDgpLDgpL/gpKrgpYvgpLDgpY3gpJ8g4KSV4KWHIOCkhuCkp+CkvuCksCDgpKrg
pLAsIOCkhuCkquCkleCkviDgpIjgpK7gpYfgpLIg4KS14KS/4KS14KSw4KSjIOCkueCkruCkvuCk
sOClhyDgpJXgpL7gpLDgpY3gpK/gpL7gpLLgpK8g4KSV4KWLIOCkreClh+CknOCkviDgpJfgpK/g
pL4g4KS54KWI4KWkIOCkh+CkuOCkleClhyDgpKTgpLngpKQsIOKCrDEsODUwLDAwMC4wMCBFVVIg
4KSV4KWAIOCksOCkvuCktuCkvyDgpIbgpKrgpJXgpYcg4KSm4KWH4KS2IOCkruClh+CkgiDgpIbg
pKrgpJXgpYcg4KSs4KWI4KSC4KSVIOCkluCkvuCkpOClhyDgpK7gpYfgpIIg4KSk4KWB4KSw4KSC
4KSkIOCkn+CljeCksOCkvuCkguCkuOCkq+CksCDgpJXgpYAg4KSc4KS+4KSo4KWAIOCkueCliOCl
pAoK4oKsMSw4NTAsMDAwLjAwIEVVUiDgpJXgpYAg4KSv4KS5IOCksOCkvuCktuCkvyDgpKTgpYHg
pLDgpILgpKQg4KSq4KWN4KSw4KS+4KSq4KWN4KSkIOCkleCksOCkqOClhyDgpJXgpYcg4KSy4KS/
4KSPLCDgpJXgpYPgpKrgpK/gpL4g4KSG4KScIOCkueClgCDgpIXgpKrgpKjgpYAg4KSq4KS44KSC
4KSm4KWA4KSm4KS+IOCkreCkvuCkt+CkviDgpK7gpYfgpIIg4KSF4KSq4KSo4KS+IOCkn+Clh+Ck
suClgOCkq+Cli+CkqCDgpKjgpILgpKzgpLAg4KSy4KS/4KSW4KSV4KSwIOCkueCkruClh+CkgiDg
pIngpKTgpY3gpKTgpLAg4KSm4KWH4KSC4KWkIOCkh+CkuOCkuOClhyDgpLngpK7gpL7gpLDgpYAg
4KSq4KWH4KSu4KWH4KSC4KSfIOCkoeCkvuCkr+CksOClh+CkleCljeCkn+CksCwg4KS24KWN4KSw
4KWA4KSu4KSk4KWAIOCkruCkvuCksOCljeCkl+CksOClh+CknyDgpLLgpYfgpLXgpYfgpJ8sIOCk
huCkquCkuOClhyDgpLjgpYDgpKfgpYcg4KS44KSC4KSq4KSw4KWN4KSVIOCkleCksCDgpLjgpJXg
pYfgpILgpJfgpYDgpaQKCuCkj+CklSDgpKzgpL7gpLAg4KSr4KS/4KSwLCDgpKzgpKfgpL7gpIgg
4KS54KWLIQoK4KS44KS+4KSm4KSwLArgpKvgpL7gpIfgpKjgpYfgpILgpLbgpL/gpK/gpLIg4KS4
4KSw4KWN4KS14KS/4KS44KWH4KScLCDgpK/gpYLgpKjgpL7gpIfgpJ/gpYfgpKEg4KSV4KS/4KSC
4KSX4KSh4KSuCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CmI0My1kZXYgbWFpbGluZyBsaXN0CmI0My1kZXZAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2I0My1kZXYK
