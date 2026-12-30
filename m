Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20555606A31F
	for <ath10k@archiver.kernel.org>; Wed, 30 Dec 2026 02:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MekONxgB;
	dkim=pass (2048-bit key) header.d=segob.gob.mx header.i=@segob.gob.mx header.a=rsa-sha256 header.s=TM-DKIM-20210529143418 header.b=QFzxOslj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:To:From:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Mj/DakdU0ezb6sU/1T84a3CHrnDLvDKALTKRZpb23Iw=; b=MekONxgBFyda8MoO286UIdY0/T
	9CMs/Bcovg1zpe/26WUF0XP5aj+DI43qNCDl+4JxHcZ1WkVHM1mim6EJDefEVms93pRgV+TxFgSOV
	K02FlOEi3ZiQBqNmj3BtT6pL7FzoUpWAOUJ5cMHpNUJy0u+DYQvHhwyd9A1YS1B15YN8N6caa4rTn
	3KFSHY38rFiC0oL3Yh2MgBPbo7fb8Hsiri/r3YNQ6MPO/xykJpLpdz1IZT8ysYIrim4IEUoQO7H0i
	IC9f/qbdSUA8I7px+oE9WiMKg93RPaYJtzefREdgxjoyiSBKVWcwfvwXGLDC8a7jwD/rtBFsJWaZn
	CFWpBNGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xij9S-00000004v48-21qV;
	Wed, 30 Dec 2026 02:10:54 +0000
Received: from repost01.tmes.trendmicro.com ([18.208.22.193])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xij9P-00000004v2z-1CBn
	for ath10k@lists.infradead.org;
	Wed, 30 Dec 2026 02:10:52 +0000
Received: from 187.218.29.253_.trendmicro.com (unknown [192.168.183.162])
	by repost01.tmes.trendmicro.com (Postfix) with SMTP id 79B53C0001B0
	for <ath10k@lists.infradead.org>; Wed, 30 Dec 2026 02:10:47 +0000 (UTC)
X-TM-MAIL-RECEIVED-TIME: 1798596645.308000
X-TM-MAIL-UUID: 49aff8e7-4c1e-4c23-be51-b102a0575b0d
Received: from correoweb.segob.gob.mx (unknown [187.218.29.253])
	by repre01.tmes.trendmicro.com (Trend Micro Email Security) with ESMTPS id 4B6C8C000205
	for <ath10k@lists.infradead.org>; Wed, 30 Dec 2026 02:10:45 +0000 (UTC)
Received: from SGCEI-MBX03.secgob.gob.mx (10.2.56.22) by
 SGCEI-MBX02.secgob.gob.mx (10.2.56.21) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1748.39; Tue, 29 Dec 2026 19:41:50 -0600
Received: from [10.0.10.83] (10.2.56.14) by correoweb.segob.gob.mx
 (10.2.56.22) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Tue, 29 Dec 2026 19:41:49 -0600
From: Sarah Lancashire <www@segob.gob.mx>
To: <ath10k@lists.infradead.org>
Subject: =?utf-8?b?4KS14KS/4KS34KSvOiDgpIbgpKrgpJXgpYsg4KSt4KWB4KSX4KSk4KS+?=
 =?utf-8?b?4KSoIOCkleClhyDgpLjgpILgpKzgpILgpKcg4KSu4KWH4KSCLCDgpLXgpL/gpLU=?=
 =?utf-8?b?4KSw4KSjIOCkleClhyDgpLLgpL/gpI8g4KSJ4KSk4KWN4KSk4KSwIOCkpuClhw==?=
 =?utf-8?b?4KSC4KWk?=
Date: Wed, 30 Dec 2026 02:41:52 +0100
Message-ID: <179859491259.1124.15147092812912509470@segob.gob.mx>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-TM-AS-ERS: 187.218.29.253-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30412.003
X-TMASE-Result: 10-3.176300-4.500000
X-TMASE-MatchedRID: NdUk2cVEpTYUBk6bcjLh2tVqhd6k0DmdyfjF8MS6pxVBRmUI+A4g/LWL
	IdIxkpCPsmznRYeE6hqNfczRoWaFQ7hhbcg8GUOa0Gn0wMvcnm9WPx536TZMQP05USGGnYJJ+cK
	0urbXUvViyuQOZndK/eaOLqeqLSisrIb1ErZspKx3m+zkUX5nnC77SjLif/8NnUMd2b0ZX2VhPh
	Lr6FkJ2A==
X-TMASE-XGENCLOUD: 484aaf7a-1fe5-45f0-90b3-a7a57e283c50-0-0-200-0
X-TM-Deliver-Signature: 60C33ACB4215395098CB56E017C8B3F0
X-TM-Addin-Auth: phCOgJ3ToQPhx08MpZhxf3X7DFNynoL4dbmgxEI27VMfhVlYAjiYQWuhRMW
	tsbJ+VFKx8yZL7QQg3KC7WWci+1unF+qRdmizzwkHtMQpIQIg5knEaIs9b9CuH5t7jOETDyNpMt
	dW3z/sjeky+H/oLs5OpJ0nsLQ3Cvt8Y0fx6BpKLA7YvXyPQ8umxJCUV7cGAAssQqy1XNUszEpXE
	7ZH6JINCvxjYn5jrW4y6PGC0cdII5mN2gvZnx2kIFZSNr/jQJxoKIJNuwEdrnL44OVwYjx1UGC/
	wDhkbFofGe12FVMPJiBfbeOLu2Tlq6WS9r8q.VZCxkoduetoHq7/1KVHIYPHXWpBeEhqjK9mdnM
	TIuGKbgWPzlZN8U73VunDBzReKn7bb5ebFqjnSXgP9V1XC9fB7JhZ1URSg84DlMXX+kXmK/bboB
	BSDtnGXhiu2Dn6hXIEvEdK6d41ghs8czJhaoO0jE9u/W2xiRpk+D16cto2m/fBAxAVskZnKJMOj
	uvbbOl9hLnrsMW6i/bLHzpHiD1/1aaQPHRKsL/vO6UpbPYiTnHOgTzm/avVnw5TlYwkQsuDwwJG
	xSWWYiDNpK0HJ3GMUx1Km+whrX6eR8nQzghixSm1WSwfhTfnOv7mRgZHxcvlOBQ6sA6jFzUJ+yX
	InZQ==
X-TM-Addin-ProductCode: EMS
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=segob.gob.mx;
	s=TM-DKIM-20210529143418; t=1798596647;
	bh=Mj/DakdU0ezb6sU/1T84a3CHrnDLvDKALTKRZpb23Iw=; l=2748;
	h=From:To:Date;
	b=QFzxOsljfw0VQsk6cKOX3mdm1zDuEPXFNSeA+/2sbzZEj2CY1vpdSBtyc98JnHYdP
	 4PWrlXCFrsBh7eSh5AyI1Qa53HxTlfhSKqTcr2AxtQq/vR/LFHQArkaYc+t329Qrcs
	 mZJ28XE6m9bIvfP604Od+6GlI30uvZvaOwTKYZrGcvxXnOYXFwxWi33ptlSSKsXUSA
	 2oQOgHwHrHzHDelzRNvXv8cjr0EigQ0XOYpnh5XNRcppbQvmai4aNn3FFHqR0sxhTT
	 j/kcHeJumbd89a7nJNhAvhj0Lqaz6XJvfmafS9PEkqZ+bFBk+bTZRpbQ/MD7QnpxUe
	 KntkYDnLOGRoQ==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_181051_585236_842B887E 
X-CRM114-Status: UNSURE (   0.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
X-BeenThere: ath10k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath10k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath10k/>
List-Post: <mailto:ath10k@lists.infradead.org>
List-Help: <mailto:ath10k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath10k>,
 <mailto:ath10k-request@lists.infradead.org?subject=subscribe>
Reply-To: Sarah Lancashire <carlocasa@i-ken.org>
Sender: "ath10k" <ath10k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,LOTS_OF_MONEY,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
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
4KSX4KSh4KSuCg==

