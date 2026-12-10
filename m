Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3BF606A335
	for <ath10k@archiver.kernel.org>; Thu, 10 Dec 2026 11:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hQlEpb3h;
	dkim=pass (2048-bit key) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=k6Nq0ApC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XtAJ1HhCMBs+mF9mKaDN9YUGGjxDWk50+LkOnFIiCfY=; b=hQlEpb3hmC7xz/
	ke65pu5f+EnOayHj3c2tIrUrC19WJ+Xh4mf6644payd62fqge+6x4y+GeH/2g9YZCC3MWyzWN3/KI
	auji5HkLg3J75SZki/MV0JG6qP99x3V+RUccln7LfiLNZhSb5udMw2AjWfJ3pX1New9pAhdJ8RQET
	GA4Q13fG7KfHK00A94xB23AMQREk6hkufP46AM+zUDn4B7ePKwqiBqJjkouebzqNQH3GP+LvZyldZ
	SkbFDnbokqmZS+Of2Hojn0IocgqbWJE0kwRwLF/ddNB2jNZycf7Xk6ECbin+CcC4dVSTguMQZ148k
	DgvzogL2nCtzfFqsapVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcSV-0000000EoFR-2AUr;
	Thu, 10 Dec 2026 11:37:11 +0000
Received: from layka.disroot.org ([178.21.23.139])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcST-0000000EoEd-1QKb
	for ath10k@lists.infradead.org;
	Thu, 10 Dec 2026 11:37:10 +0000
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 243EB82F83;
	Thu, 10 Dec 2026 12:37:06 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z5pxzV3sEAM5; Thu, 10 Dec 2026 12:37:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1796902625; bh=buwwUi78+gRz6d9FqbimulwHj/FwuJZlcFyoIJ/ndi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k6Nq0ApCpycRlQvn7ZxTJLDMkPaO0aqiPOPb7ymE3rP0J9+MV1PnfvQRDkD3bpaB+
	 lHMXCSI8Tmjgt+ipMQADyoQC//YJozQYALOEcYebTaw4ft6cqvPlTvKl3mf87kykkl
	 KGj5DvbdhGL27vcGbQeCm+tqFntBo2h/1/jgWbeaVc9U2ehvnjJAEVWHqcdQ/M2/0v
	 pNgKEPmzl7B8f2zh4Dcx7b02HO8ymxKFa4n1ASyeZvrYdYkDWU6wgd4ieJxlZk4hiK
	 VEhs9fM648LPw6A3auIsrU6HNzsx6P+5rs6h/loBm3I4iFG3YfjKoRk/6oJKnBy4Kd
	 xbYDYcw61OgzA==
From: Florian Maurer <fmaurer@disroot.org>
To: Chaitanya Tata <chaitanya.mgit@gmail.com>
Cc: Florian Maurer <fmaurer@disroot.org>,
	Jeff Johnson <jjohnson@kernel.org>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>
Subject: Re: [PATCH ath-next] wifi: ath10k: disconnect stations on every firmware restart
Date: Thu, 10 Dec 2026 11:36:47 +0000
Message-ID: <20261210113649.3085487-1-fmaurer@disroot.org>
In-Reply-To: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
References: <20261208181717.710199-1-chaitanya.mgit@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_033709_656375_F25643DD 
X-CRM114-Status: UNSURE (   9.07  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: ath10k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath10k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath10k/>
List-Post: <mailto:ath10k@lists.infradead.org>
List-Help: <mailto:ath10k-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/ath10k>,
 <mailto:ath10k-request@lists.infradead.org?subject=subscribe>
Sender: "ath10k" <ath10k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chaitanya,

On Tue, 8 Dec 2026 23:47:17 +0530, Chaitanya Tata wrote:
> Compile-tested only (x86_64, W=1); I don't have ath10k hardware.

I tested it on an Aruba AP-325 as a client of an ath11k AP, with ath10k
from backports 6.18.55 on OpenWrt. 

I restarted the firmware with simulate_fw_crash (hw-restart, assert and
hard) after 1000 warm-up pings, on open and WPA2 links. Without the
patch, the client stayed associated, but no ping got through for the
rest of the run, 40 to 60 s (17 of 17 runs). With it, only 2 or 3 pings
were lost (14 of 14 runs).

Tested-by: Florian Maurer <fmaurer@disroot.org>
Tested-on: QCA99X0 hw2.0 PCI 10.4.1.00030-1

> Other vdev types, AP included, are not affected.

On the router question: I saw no problems with an AP on the same radio,
as in a repeater. The client reconnects and the AP still accepts new
connections.

Clients already connected to that AP still stall until they reconnect,
with and without the patch. With ath10k-ct I saw the same for OWE
clients of an AP and on mesh links (open and SAE). That is a separate
issue, but it may be worth handling AP and mesh interfaces after a
restart as well.

Regards,
Florian

