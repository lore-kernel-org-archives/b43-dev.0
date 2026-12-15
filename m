Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF6B606A31F
	for <b43-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kf2M3DoF;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Gk9V5Lm5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Cc:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:Subject:
	References:To:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QbxXFFXw/iM7Rnt2Evc64dXBkSXCPc42Y/mDM1Wq5tw=; b=kf2M3DoFYIcUQzXkbkMN7gHT7C
	cdd7rWxUfS67JbqaPWBkSndRiJhcJBFKF2oSy4/dy6thS+0PMlgkCKW1ar4OLLhQy06/JC2LJoowo
	P0IWoslfH9GhqrtYvJkMcsXdf15iNZMuNBgeJ7iYeSwC3q71Gw00gp+7mlJQOX/MMPUhCMW3A6dUx
	3PiIrlOdeB2sg49NexzLIyVqZhaOvyByyXz3Fl01N5+qEQp9ZwbE/bN9CSFK/JKQPsNDknaiUA4Mm
	Zhv85SqN9EamOeS/Og9ya8sqgEFjDUVqe1zbclowyduIdDZb8G6MvOajz0LWB2BRQCxTR/SbuPvWb
	mihZAY0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYWn-0000000BVoC-0woH;
	Tue, 15 Dec 2026 19:49:37 +0000
Received: from mail-westeuropeazolkn190130003.outbound.protection.outlook.com ([2a01:111:f403:d201::3] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYWh-0000000BVna-2XCB
	for b43-dev@lists.infradead.org;
	Tue, 15 Dec 2026 19:49:32 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DaBjFQVNCqqQ6jv4IxpJ9nSWfG1c25S28AC8WaWStD/tvSMNgqMcYD7wWoKM1nurc/eOpbzsqsloobn7S3fUVLDGaOOeGvM2hZc/B2st/SMYrZuTvXzYs19DnfcLL9xVSuZcoSjUyy3Qh2x6aDHNQPbY2RP/NTVm/ErdgceurGj4peAiNl6vYm2ZrpQlbW+QvK6gPR4iZ1ONNZLiJW/MDDz6gzsemdpx9KN0/0xOWceBP6bx5HFdipbfU2x1GeIjYKjWzb2nPO5FdAZlSnZuAdXjuquQyUvMPYx1ws0eUqSeZ2eFRELdsed7PK47EBM1WfvG/f6A7UWqrFKd2EOuOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4GSkyQfc0qhY+NQbqmr8ioeYVRDfwQDLMQqpAWBXO7k=;
 b=FYsliy60aYLMkv9RKvPSzh+am+TUudqvP6J3wInCVTFEEXxgscvo8+GqeKE6PsKThioMIzp2qYJHZzk8iC4GC0hoeRBF8DBhxZCA7jm4A66Byykni7R+m7OykiQZ0jKqrWfxk5MzjyQzry+1ndERFckp9C3u4McWHLrGWdD2f9hMXEdBjJi6OdVXiZV+HLA2ho4vn2OurIIBudfG6Fvd9+Sm9OWE0ld2hZqB/Sp6Le6ZklEXo65a6Gk+MddT6gs8vg/AxycaQs4pns37rA0N8ecqcA1weaXxK23MhEhgN0As0/2kFjt8lYd2Nu/QYmv2eTsoU/11JfDKbgmNYBeXTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4GSkyQfc0qhY+NQbqmr8ioeYVRDfwQDLMQqpAWBXO7k=;
 b=Gk9V5Lm5pWJn57WpsvwRmVrfMoUlykn68Kzjd4k4wrr3la5NduiTCWw/uM/UNPkNXwBpdjmptj5pJOmVvirOqYdYgMlzToJGlJEZunyhcfaOGafnbJWnqmDAv0AWIvkFekuLGqErMmbAdQIAY/BnZXogIqPsBRDa4w8Srv4oRgp1LUhYO1E28UEGag0nmZGnfxKRW8GRnL/OXIFTQNg8+RHSa2GTypfYgZrXn/6K8m8HJQWIJZVGrNyHCAlVhyphBulZO2AtmaMCIV4p4VE3nQJp6Cj+7xrgKeXP1pAOgsn1VUJFD7MIMrdYeuOECLh62lXgKs0wJeZty6yYbbQ9EQ==
Received: from AM8P190MB0963.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:1c6::7)
 by BR2P190MB2797.EURP190.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec 2026
 19:49:23 +0000
Received: from AM8P190MB0963.EURP190.PROD.OUTLOOK.COM
 ([fe80::b71:5336:8fd0:af6]) by AM8P190MB0963.EURP190.PROD.OUTLOOK.COM
 ([fe80::b71:5336:8fd0:af6%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 19:49:22 +0000
Message-ID: <AM8P190MB0963B733E6D0C22BC201D4078F5F2@AM8P190MB0963.EURP190.PROD.OUTLOOK.COM>
Date: Tue, 15 Dec 2026 20:49:21 +0100
User-Agent: Mozilla Thunderbird
To: alessio.ferri@mythread.it
References: <20261109-bcma-ac-rev1-v4-0-de1262c18b54@mythread.it>
Subject: Re: [PATCH wireless-next v4 00/10] bcma-ac-rev1: support 4352/4360
 rev3 chips
From: egc <egc112@outlook.com>
Content-Language: nl, en-GB
In-Reply-To: <20261109-bcma-ac-rev1-v4-0-de1262c18b54@mythread.it>
X-ClientProxiedBy: AS9PR06CA0336.eurprd06.prod.outlook.com
 (2603:10a6:20b:466::6) To AM8P190MB0963.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:1c6::7)
X-Microsoft-Original-Message-ID: <f728476b-d73b-4823-ad93-5aaba700deb5@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: AM8P190MB0963:EE_|BR2P190MB2797:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7e7f55dd-a29e-42d4-a556-57bf651a0c12
request-id: 1909a7f9-2a50-43bd-90e1-08df5ae4833a
X-MS-Office365-Filtering-Correlation-Id: 1909a7f9-2a50-43bd-90e1-08df5ae4833a
X-Microsoft-Antispam: BCL:0;ARA:14566002|24021099003|39105399006|4140399003|25010399006|8060799015|22141099003|37011999003|6090799003|5072599009|19110799012|15080799012|23021999003|40105399003|3412199025|26104999009|440099028;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?TmpMK0g2SXdic3dlZ01SQjg1Z05JZ2dzdjl2YWtEUWdyVURhN3hwL2hxd0Vi?=
 =?utf-8?B?TVhPQVU0L3lPVDVWN2tPNm5sZURqWEEwL054VEE3bzlmRzRobUNyUTJwekkx?=
 =?utf-8?B?dEVCbU5BRDJTaVZ5RlljaWJMQ3BTbnExZ0NyVzRvSkVsbUt1eTlpSjMyV29L?=
 =?utf-8?B?M2g3WDRSMEZoVFhDNDZkMndoWmxZdkZOcXV0eFc0RjJlaWRrS1QwZUE3bERH?=
 =?utf-8?B?ei95RW5NelpWWENsRmQ4OFZibk1SSzJZQVZlcmV4a2loVDZ2aEJqOXY5QlRu?=
 =?utf-8?B?MUNyTFkvK2NLR3hVL0lKcDFYSDhZMmhDWVlQRENYUVlOc28vLzNxektGeGVJ?=
 =?utf-8?B?aFFlR1B3YmNLU2ZPOVVtQ09RZ1U5YkRLemFmZEV6aEZ2SHhyV3JQcFM3ZjRG?=
 =?utf-8?B?M004c1poYW13cXZWMHd1bXY3QzIxa3hoY0UvZytudlJHNnpPUFRLbTQ1V3FU?=
 =?utf-8?B?QlFoc0lKdGJRd0REN0pNT1VxcDJEbEZoM2Jha0pZNzRsRGNSTmZkZE4zZUY4?=
 =?utf-8?B?VTlNRlBTMDczSGVDZlJ6Y1dXa085bUJUL2FvczljZXhHSWpvZHhBSDhDSk9v?=
 =?utf-8?B?VWxxcDcycHh5N2ZaQW5ZRW96aU9vSWsvQlRCdVJKWnZ5R1JDd21GWjVCN2sr?=
 =?utf-8?B?NEhFTjJ3ZU1NNFpiS3hZeFlRTUMrck5vdFhIUjdHbTdZRjc0akhuOExHVVY0?=
 =?utf-8?B?bU9ydWdRWGFPVVpTdUViN2x4azhzeVZnenVpSUpJN1NCZVBIbkt5NERreWVh?=
 =?utf-8?B?Z3NrdWw2VE00QW5SdnlYUlpnYklHbnMrcVNkeTQ1eEh0UkV0MG9wSklTNGYv?=
 =?utf-8?B?aEcwOG5uWVVuR2wrM3VqTW5VVUgyMFBmVzJQdVl3WGdBbHZrS1FhUk55eGNV?=
 =?utf-8?B?cE9aTjUxMGUrQyttMm5LeHRtajR1QlluSlBuTWIvL1pGV1M5MndEWW1HL0ds?=
 =?utf-8?B?NUVWd2REUzUwalhyR3JtN0E4c0s5M1dlVzBOMjFzRm5BdUVuWmNsYW9tS3lM?=
 =?utf-8?B?bHEza0k0SEdRU3RBMjY4dnNmdFI1TUJkTjBKOVJabzVNYSt1U3RzbzBTZ3Ru?=
 =?utf-8?B?U3I1VWJ2bGZVQUd1Q05EY2IxUktVK3dWejJHQ1EzLzM5OFUxb01HSDVpeDNP?=
 =?utf-8?B?QWVyUXZ4dDBybkp5RlppZ095bkJKSHhmcmpvdlFhajVXa2Vyd1NBWEo2Wk5O?=
 =?utf-8?B?YzJVTVBUT2RTZ29wMnBSZ2RiSzRReXcyNzhQQ3RORnFOK3RvOVNWUEk1T1Jx?=
 =?utf-8?B?dmEwYkRwcUswZHZrRWgvcnJHNlZ4Z212L2lveWJMQVEwL0Q5VlpFYlMzZUlU?=
 =?utf-8?B?bnpEd0ZXenpWbzlwNzNkUG9MMU9wYjRoU3ozd0xtYW5MbEFTVXdVeWhkMVBL?=
 =?utf-8?B?cTZUZVV2L05maEE9PQ==?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZkFBV1lBakhSQUVGK1BOUW5IR1lZOXp4NGRJYkxESXU0VUVyN20wWStNajVL?=
 =?utf-8?B?aElhTDBOdnI5ekJibklkZXVaNU56SXA1ZXFDU0RrUGg0SThmMDY3VndIdHpX?=
 =?utf-8?B?NHE0cXM5cnQ0U2dJSTl5K2cxbFJ1dkRBODFJWXUvQWYwang4UWQ5MXpZdXVh?=
 =?utf-8?B?UnU1R2lXR01OWFl1eG13MXRPOCtnSGJtdm9IWEV6WmtMaWMwTXdCK1I0dUx2?=
 =?utf-8?B?ZmZQeW9INEF4dkh4cVB3R0FEUXQ5b3E1YjRWekdSMWJhOG5ITFhDK3h3S1Rs?=
 =?utf-8?B?cTFnT2NubzQzYjd5WVU4WnF1b0N2S3k3STNiLzVGSlk5bEFHL2dLbitSQ0lE?=
 =?utf-8?B?aHM3UkNvSXl1R3kwd2xzV1lybE5mTXRXU2tUWSs5U1RuS25jN1R5MHNpR0Q4?=
 =?utf-8?B?VGRLNGNjaUpRVC9xN1AvYWFiL2JiVUJtQ284RnB1QVA2LytHR0JUYTh1Q0Uv?=
 =?utf-8?B?RktoSlFuQXd4WjNIaURlYXhqTWdNYzRHbm11ZXZuQXNybWFKM3VpMmp6Tlh0?=
 =?utf-8?B?RElQV29YdU5rTkNKUTg1YzNURVEvelY0UnpzdDBERi9yN3JZUC9hQ1ZtNlI0?=
 =?utf-8?B?bjhaYjZmb2ZnbTVYUUpmK0xINFVyU3dSYkJCRENpMjcrdTZJTDE0dDduVTkx?=
 =?utf-8?B?N1hwSGJWWFpkTDVwNGw2WnZQNDNzblRhNTNHZ1hxMkZ5ckZwOU9wSUVzT2Ry?=
 =?utf-8?B?emw2OG5FUzhzbVZvUnhBVUVLeWM0K3c1c21MckU4RkE2VkxXUjdaY2I2dWUr?=
 =?utf-8?B?RG9jQnBRc2JXdkN0dEExOURuU3IwUDFqbzd6bkVzeS9Sdk5UTUxPSkNvMlJE?=
 =?utf-8?B?SW8wSkhMb1lvRURRSTF0K1JGS2Vvd2d2elQ2TEdrUkhBMmNQbzlNUm1GbkdX?=
 =?utf-8?B?V3FGSUR0b2ZhZllGUktPeG5KYSs1cWdlMTYzRFUzMElIc3lVOWJYcTlnRnla?=
 =?utf-8?B?K2ZTU3h3VFpWbXpOSk1Felk0S200YU92YXE5SktGVGQxekROYVZDMDJ6OUF6?=
 =?utf-8?B?ZVNUYkp0bnFUQmlCNWxxc0xOTll2VkdqWGpBU0J5Y3Iwd3EzWVFQR0xIOUFx?=
 =?utf-8?B?YXhCN0NGdG9NaGx6Q1FxS2tiOHZTZkhRbjZDK1BsR0dLZlBYUGVwT0p1b09n?=
 =?utf-8?B?U0k2RUVheFZuRTVrczlzalpFak5YT1ZJaEZlSGJvN0NpU01KdlRDMXlnUmxC?=
 =?utf-8?B?M0c2b0pBckRsZUF6VFpSeWlmOUF2Q2ZvQ0VVYytLNmFveCtFQXNJNmJRY0VK?=
 =?utf-8?B?S3VORDBiUHduSFFGTUhHN1N5Y3ZWUVQwNm54RHZWUWZTVEF5eXU4aGYrNDd4?=
 =?utf-8?B?TkMwRVJ2eWZzbFNrdGg0V01heGcxb2xTUzBBT0E2VFEwUlhsdm42Sk1zcFJy?=
 =?utf-8?B?bk5WdDZIa04vaEc0MTRNbUFkM3pDZVRIVStWTCt5RDRSWVQ1V3JvNEdyS1FE?=
 =?utf-8?B?Y3EvZk93SmN4ek1yL2xCZFcxcSt5aWY4UGRHcXI1aFVHUlpIWHZmbnJNWk1r?=
 =?utf-8?B?R3IxMTI4R0grODh1VGd5eFptUG1tbzNqcFpvQjBzOG1xMHNRZUExSEdWeXho?=
 =?utf-8?B?RDZyZXR2L3hZdUMwNTNFVDhWQkszOUx4dFQ3UGJGUjRjWUhhN3F1THFibWhW?=
 =?utf-8?B?M3hGKzFWNStzL0RsR1Z4bEwwbFVtcExlbjJIdTV0NWE5QlB4TU40NUFFenJC?=
 =?utf-8?B?eElmQTdoZHhJMTAzUDhqalR2T0pETHhRWmxsVnhZcy9wMDVzOXYzc2psMzZF?=
 =?utf-8?B?d29RYVlpRUxiMzNXeHAybEpsL1pKVFFDNHdpZW1CNEM0RGpESk1xTTgwOVF1?=
 =?utf-8?B?cE4zelY1aUt5Smg0M3BLR2s0bkJEandGc2JwRy9icXNQYjh2UXgrNlF6R3RF?=
 =?utf-8?B?ektQSk9CZnQrbm9xYnJ2S1l2aysvUUFSSFkwK1NnY0t6VDRFcXZhQUZFKzhF?=
 =?utf-8?Q?DO6LFUJ9QUhHqRdyhrkiiJQjBHN1HhaU?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1909a7f9-2a50-43bd-90e1-08df5ae4833a
X-MS-Exchange-CrossTenant-AuthSource: AM8P190MB0963.EURP190.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:49:22.7574
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2P190MB2797
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_114931_648597_90FD1EBA 
X-CRM114-Status: GOOD (  12.23  )
X-Spam-Score: 1.9 (+)
X-BeenThere: b43-dev@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: b43/b43legacy Linux driver discussions <b43-dev.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/b43-dev/>
List-Post: <mailto:b43-dev@lists.infradead.org>
List-Help: <mailto:b43-dev-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/b43-dev>,
 <mailto:b43-dev-request@lists.infradead.org?subject=subscribe>
Reply-To: egc112@msn.com
Cc: vit9696@protonmail.com, ville+git@takio.fi, linux-wireless@vger.kernel.org, linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, egc112@msn.com, b43-dev@lists.infradead.org, m@bues.ch
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "b43-dev" <b43-dev-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMDksIDIwMjYgYXQgMDI6MTc6NTBBTSArMDEwMCwgQWxlc3NpbyBGZXJyaSB3
cm90ZToKID4gTW9zdCBvZiB0aGUgc2VyaWVzIHdhcyB0ZXN0ZWQgYnkgRXJpayBDb25pamluIGFu
ZCBWaWxsZSBUYWtpbywgYm90aCBhcmUKID4gY2MtZWQsIGJ1dCBpIGRvbid0IGtub3cgaWYgaSBj
YW4gcHV0IHRoZWlyIHRlc3RlZCBieSBkaXJlY3RseSBpbiB0aGUKID4gY29tbWl0IG15c2VsZiBv
ciBpZiBpdCBpcyBhIHZlcnkgc3VzcGljaW91cyB0aGluZyB0byBkby4KClRlc3RlZC1ieTogRXJp
ayBDb25pam4gPGVnYzExMkBtc24uY29tPiAjIE5ldGdlYXIgUjcwMDAsIExpbmtzeXMgRUE2OTAw
LCAKTmV0Z2VhciBSNjQwMCB2MgoKV2hhdCB0aGlzIGNvdmVycywgc28gaXQgaXMgbm90IHJlYWQg
YXMgbW9yZSB0aGFuIGl0IGlzOgoKTW9zdCBvZiBteSB0ZXN0aW5nIHJhbiBvbiB0aGUgc2FtZSBj
aGFuZ2VzIGFzIGNhcnJpZWQgaW4gT3BlbldydAoodGhlIGJjbWEgcGF0Y2ggb2YgdGhlIGttb2Qt
YjQzLW5leHQgcHVsbCByZXF1ZXN0KSwgb24gT3BlbldydCBtYWluCndpdGggNi4xOCwgbm90IG9u
IHY0IGJ5dGUgZm9yIGJ5dGUuIEFsbCBib2FyZHMgYXJlIE5vcnRoc3RhciByb3V0ZXJzCndpdGhv
dXQgYW4gU1JPTSBvbiB0aGUgcmFkaW9zLCBzbyB0aGUgcmFkaW8gZGF0YSBjb21lcyB0aHJvdWdo
IHRoZQpOVlJBTSBmYWxsYmFjayAoc3JvbXJldj0xMSksIGFuZCBhbGwgdGhlaXIgQkNNNDM2MHMg
YXJlIGNoaXAgcmV2IDM6CgotIE5ldGdlYXIgUjcwMDAgYW5kIExpbmtzeXMgRUE2OTAwOiBib3Ro
IEJDTTQzNjBzIChjb3JlIHJldiA0MikgY29tZQogwqAgdXAgYW5kIGhhdmUgcnVuIHRoZSBvdXQt
b2YtdHJlZSBiNDMtbmV4dCBkcml2ZXIgdW5kZXIgbG9hZCBmb3IgbWFueQogwqAgaG91cnMsIHdp
dGggbm8gYmNtYSBlcnJvcnMuCi0gVGhlIFBNVS9QTEwsIHRoZSBQQ0llMiBIVCByZXF1ZXN0LCBG
T1JDRUhUIGFuZCB0aGUgTlZSQU0gcGFydHMKIMKgIChyZXZpc2lvbiAxMSBmaWVsZHMsIGxlZGJo
NC0xNSwgYm9hcmRmbGFnczMpIHJ1biBvbiB0aGVzZSBib2FyZHMuCgpJIHRoZW4gYXBwbGllZCB2
NCAwMS0wOSB0byB0aGUgc2FtZSA2LjE4IHNvdXJjZXMgYW5kIGNvbXBhcmVkIHRoZQpyZXN1bHQg
d2l0aCB3aGF0IEkgdGVzdGVkLiBUaGUgQkJQTEwgdmFsdWVzIHY0IGNvbXB1dGVzIGNvbWUgb3V0
IGF0CnRoZSBjb25zdGFudHMgSSB0ZXN0ZWQgKFBMTF9DVEwyIDB4MGMzMSwgUExMX0NUTDMgMHgx
MDBlKS4gVGhlIHR3bwpiZWhhdmlvdXIgY2hhbmdlcyB0aGF0IHJlYWNoIHRoZXNlIGJvYXJkcyBJ
IGNoZWNrZWQgb24gYSBOZXRnZWFyClI2NDAwIHYyIChCQ000MzMxICsgQkNNNDM2MCByZXYgMykg
ZnJvbSBhIGNvbGQgc3RhcnQ6CgotIDAyLzEwIHNraXBzIHRoZSBCQlBMTCB3aGVuIEhUIGlzIGFs
cmVhZHkgdXA6IG9uIHRoaXMgYm9hcmQgdGhlCiDCoCBCQ000MzYwIGNvbWVzIHVwIHdpdGhvdXQg
SFQgKENMS0NUTFNUIDB4MDAwMTAwNDApIGFuZCB3aXRoIGEgNDAgTUh6CiDCoCBBTFAgY2xvY2ss
IHNvIHY0IHByb2dyYW1zIHRoZSBQTEwuIFRoYXQgbWF0dGVycyBoZXJlOiB0aGUgUExMIHN0YXJ0
cwogwqAgYXQgUExMX0NUTDMgMHgwMDEzMzMzMyBvbiB0aGlzIGJvYXJkLgotIDA0LzEwIHNldHMg
QVNZTkNHUElPIG9uIGV2ZXJ5IGNoaXBjb21tb24gcmV2ID49IDIxOiBDT1JFQ1RMIGdvZXMKIMKg
IGZyb20gMHgzOSB0byAweDNkIG9uIHRoZSBTb0MgKGNjcmV2IDQyKSBhbmQgZnJvbSAweDA4IHRv
IDB4MGMgb24gdGhlCiDCoCBCQ000MzMxIChjY3JldiAzNyk7IHRoZSBCQ000MzYwIGFscmVhZHkg
aGFzIGl0LiBCb3RoIHJhZGlvcyBjb21lIHVwCiDCoCBhbmQgcGFzcyB0cmFmZmljLCBhbmQgdGhl
IEdQSU8gYnV0dG9ucyBhcmUgc3RpbGwgcmVnaXN0ZXJlZC4KCk5vdCBjb3ZlcmVkOiBjaGlwIHJl
diA0IGFuZCBsYXRlciAoMDIvMTAsIDAzLzEwKSwgdGhlIHNpbmdsZS1iYW5kIFBDSQpJRHMgMHg0
M2ExLzB4NDNhMi8weDQzYjIsIGEgcmFkaW8gd2l0aCBhIHJlYWwgU1JPTSwgYW5kIDEwLzEwIChi
NDMKaXRzZWxmOyB0aGVzZSBib2FyZHMgcnVuIGI0My1uZXh0KS4KCkVyaWsKCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KYjQzLWRldiBtYWlsaW5nIGxp
c3QKYjQzLWRldkBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vYjQzLWRldgo=
