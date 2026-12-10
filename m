Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC5F606A335
	for <ath10k@archiver.kernel.org>; Thu, 10 Dec 2026 20:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oIwbvmAo;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=Fn7wvtHF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cdMlUkm89VTpp60Mts/OOYRenudaZA2X74AWI7NYAJA=; b=oIwbvmAoFErc0t
	Sq9SavdKrkNcVFYN2MucWDZcTeyeugRmluG7ZfpNQcjvkfNZ4K6YUa/D/bZ0WCloRcbqMllGQG4KK
	IMdsQSn/TG159mpvqY2jI/uinkmHoQU4PwZit/PNpQG1QTXKW6f+Hw44C98Ptn2mry8IWMdzTZmRB
	0h3F+P69eX8mHSC1Fb/RMjDFjcSwr5H9EGaOpy+2pTvXPhHIWvKtchpInXmUbJf5lAsbs7B7V1Yvl
	t51VlnbKGQOFMowWYWS0pi3oz8QdXcXnOXXrqITmMPZomGzKcHlZSzgQVKEZgUapK9N2apFUDkWfP
	qHtTJ/6K9PDxZMH6219w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkvK-0000000GYgM-1RoQ;
	Thu, 10 Dec 2026 20:39:30 +0000
Received: from morty.yoxcu.de ([2a03:4000:4d:ce0:247a:4aff:fec8:b5a6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkvH-0000000GYfh-3ycp
	for ath10k@lists.infradead.org;
	Thu, 10 Dec 2026 20:39:29 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7E8631D87AF9;
	Thu, 10 Dec 2026 21:39:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796935161; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=cdMlUkm89VTpp60Mts/OOYRenudaZA2X74AWI7NYAJA=;
	b=Fn7wvtHFSoDO/P8wNSqtenMJg5lcKeCmMeVasWjQKJeDPL0uXuRa3/dF3mY7K5Jf0CYl5s
	bnxI1t1GEK9zxVv8bOw5CKsfiFozmSf0eATkIfK1xwuUtaK0jSY/KpBMGrXXG+YVNW/YXU
	BMHQyJSpNZiJRJQy4NYGme9F3j/TzIeknmRh6vN31xM8UDa8qAY8GrWPoHqF00OVcfBmOR
	pPumxABmB3paGeMNYWrnQPc2lISHgwTkA+zIkJqAw48Rts/XX9NlpH/Lu4JwLyKqZSGCOo
	OksWoc22hPYC+HWdkj3qzmohcvgnaLe3/npzYj5E2VcQ+oF/csjf/V4iYY8EKg==
From: Michael Auer <mick@yoxcu.de>
To: Shunsuke Nagashima <shunsuke@nagashi.ma>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Heidelberg <david@ixit.cz>,
	James Prestwood <prestwoj@gmail.com>,
	Conn O'Griofa <connogriofa@gmail.com>,
	Tawheed Makhdoomi <_@tawheed.cc>,
	Fabricio Akio <fabricioakio@gmail.com>,
	Orel Fichman <orelmz@gmail.com>
Subject: Re: [PATCH ath-next v2 0/2] wifi: ath10k: WCN3990 station fixes for failed connections
Date: Thu, 10 Dec 2026 21:39:07 +0100
Message-ID: <20261210203907.1747435-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209-ath10k-series-v1-send-v2-0-d46cc978b62e@nagashi.ma>
References: <20261209-ath10k-series-v1-send-v2-0-d46cc978b62e@nagashi.ma>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_123928_206233_B19C0D9D 
X-CRM114-Status: UNSURE (   3.82  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shunsuke,

I tested v2 on a OnePlus 6 (WCN3990, WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1)
with both patches backported to a 7.1-rc1 based kernel.

A connection attempt aborted before association now logs
"down (never up)" after the vdev stop, a normal disconnect still takes
the vdev down in ath10k_bss_disassoc() only, and Wi-Fi reconnects
normally afterwards. No firmware crash and no failed WMI command.

Tested-by: Michael Auer <mick@yoxcu.de> # OnePlus 6 (WCN3990)

The suspend numbers from my v1 test (modem asleep 77 % after an aborted
connect instead of 0 %) should hold for v2 too, since the code is the
same.

Michael

