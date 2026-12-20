Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD36606A31A
	for <ath10k@archiver.kernel.org>; Sun, 20 Dec 2026 15:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iHOGw1o9;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=N2ucWcvM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qTGFCpo/Nk/n5fPfrszEa5Hf1ZDMhMoT1M2gQKAa4kg=; b=iHOGw1o9iuRPCI
	Lsjj9EpRhz48rHH/858m9okqUnvXa97zKnIcYiYPDAeCz0TWNrcMDRm9/gJxLDLRfYYNkKO9DvmZ/
	GeSc38fMcAAuDWQ/IVaPoRqVbyjijTV8CFbggKSkayH9WCL7v1BoYD4bUrp0Mx/83kbKqvTmjosGJ
	9ZBsCrYNmFy+T+a8mzYPr4QefD0DunhZNvIjfGaiko57CKJaRGqSIM1N9eFRcgkj2HuO3j5JXjx/z
	lN+5486fggRGkSYXvSHrrOWvU4LsmsUPe3/htxASLOyE32duiThV9GmUBf3hLAQfjgTv8+EzzpSx+
	2+rQ4mpvjsiMz2lMTh5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIZJ-00000006QIx-0gx0;
	Sun, 20 Dec 2026 15:11:25 +0000
Received: from morty.yoxcu.de ([2a03:4000:4d:ce0:247a:4aff:fec8:b5a6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIZF-00000006QGy-3zZp
	for ath10k@lists.infradead.org;
	Sun, 20 Dec 2026 15:11:23 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7203B1D87D9C;
	Sun, 20 Dec 2026 16:11:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1797779472; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=qTGFCpo/Nk/n5fPfrszEa5Hf1ZDMhMoT1M2gQKAa4kg=;
	b=N2ucWcvMAWkdmWiNYm/palrKykE3uaAHZFOMKvUgzgV43oLmpegJHD/6tXHV9GLnZartsn
	c8s9TUWdV02ttm5cn0KzS/S7kmXFwhuv2RBTV8ZkEMf1pDlbksXBblHDi3vYJ+n1HeD4hV
	I3X909qt8tTL5jBUwmbB26arfkDRvydBoqqskP2XEvDbpgRvdaITZQ0cNV2y20smsJVAWY
	F8Fi/HrESRxSi483nx1T+PwvlFJ+ohi3yndjLq7kHEoG8D6Wrl/l5C+lyrcR2BU6qqkc/D
	FnhxaGNrBP4kBnfhKle/uBrUPWFCXPhuM4jmiQhpL0L1NdVMCMeXGV+qHFbx/A==
From: Michael Auer <mick@yoxcu.de>
To: Tomas Paukrt <tomaspaukrt@email.cz>
Cc: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	Andrey Bondar <a.bondar@8devices.com>,
	Felix Kaechele <felix@kaechele.ca>,
	David Heidelberg <david@ixit.cz>,
	Shunsuke Nagashima <shunsuke@nagashi.ma>
Subject: Re: [PATCH ath-next v2 1/5] wifi: ath10k: complete key installation on WMI event
Date: Sun, 20 Dec 2026 16:11:00 +0100
Message-ID: <20261220151102.2542913-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215204826.32040-2-tomaspaukrt@email.cz>
References: <20261215204826.32040-1-tomaspaukrt@email.cz> <20261215204826.32040-2-tomaspaukrt@email.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_071122_141977_1B63ADF0 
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tomas,

You asked in v1 whether this also works on WCN3990. I tested v2 1/5 on
a OnePlus 6 (WCN3990, WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1), backported
to a 7.1-rc1 based kernel, in place of my patch. In 6 disconnect and
reconnect cycles every install key command (key removal at disconnect,
group and pairwise key at reconnect, 18 in total) got its
WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID within 2.5 ms. Disconnects took
about 0.3 s, without the 3 s timeout, and there was no "failed to
install key".

Tested-by: Michael Auer <mick@yoxcu.de> # OnePlus 6 (WCN3990)

My "wifi: ath10k: wmi-tlv: complete key installation on the WMI event"
[1] fixes the same timeout for WMI-TLV only. Yours covers it, so Jeff,
please drop mine. My patch 2 in that series does not depend on it.

[1] https://lore.kernel.org/linux-wireless/20261210205251.1753951-2-mick@yoxcu.de/

Thanks,
Michael

