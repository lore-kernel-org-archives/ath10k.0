Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D63F606A327
	for <ath10k@archiver.kernel.org>; Thu, 10 Dec 2026 20:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ftJAFV8J;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=wnQ+gmyZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wAbKFFY0aRFjxprmPNUBn32OTwc2wjivtHLsCOibTsI=; b=ftJAFV8JJtniIbkrb3xVtpfppa
	pKgMULyHnwgvziUSpZMChUzsIdakmGJZUP5IATGCyxrdUrpZdGL9PQXebRwTB6rvKNFAPovLzqOG5
	LJ+4X3czWzMnYQvxCf5z9mM/ySCGJrirvqa55muadeTvVF/OMtyYptXR+dCvrVJOhD3JFSSh5dDPq
	sCLR3i+nd2clzV+2T5tcq3lQlJ+3Y69hZ3Fa4s7umtDebZifU1yiDQV3URKqLa5Hn3OYwhpvL31is
	LVT7Z5ItZnNbbWKLNmjcnSPLq7HDr+iG3fPxbKrJUPL+fjk6Sxg8kg18Vtv6EwhzB7PCbKesiApV3
	TUgIz5lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl8W-0000000GbHb-125F;
	Thu, 10 Dec 2026 20:53:08 +0000
Received: from morty.yoxcu.de ([194.36.144.171])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbl8T-0000000GbFe-0Tz5
	for ath10k@lists.infradead.org;
	Thu, 10 Dec 2026 20:53:06 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CF2641D87B39;
	Thu, 10 Dec 2026 21:53:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796935982; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=wAbKFFY0aRFjxprmPNUBn32OTwc2wjivtHLsCOibTsI=;
	b=wnQ+gmyZPMGOvkBJhfwQj4Kqq93oF6tsnWRzyhqr7QbkWcaJxG466pTIPQZ9NQHyk9T8i6
	DuTaCbAXzcBT57SODMp2ihGVX9LrY51kSZDIsyVbgzrMHaZO74UbLQtsRaZ8DYZUdh6Hpw
	TDPa7fp49F83+OBEfKtMsCYbC23jAVyH/zwkfkIoW318CF/w34AqthVlwz5nofcIRrK3dm
	Y1bgGqLgqFZXpBVNS12QGmDS573zMHGDvRgaEHlYf+fvTsmw9jOtcKbX6Zj9dDa7UkCKOg
	bI+C/9/HNe30I1vZmTZ3JBDcQs81RMfb/w3kfn30RBMd+C7AAYOnht9+2Fx08A==
From: Michael Auer <mick@yoxcu.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Shunsuke Nagashima <shunsuke@nagashi.ma>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Auer <mick@yoxcu.de>
Subject: [PATCH ath-next 0/2] wifi: ath10k: WCN3990 station disconnect fixes
Date: Thu, 10 Dec 2026 21:52:49 +0100
Message-ID: <20261210205251.1753951-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_125305_305970_E6DC8CE2 
X-CRM114-Status: UNSURE (   9.96  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On WCN3990, every station disconnect stalls for 3 s on the key
removal, and afterwards the WLAN firmware keeps the modem awake until
the next association. On a OnePlus 6 the phone then draws 100-270 mA
in suspend instead of about 20 mA.

The series applies on top of Shunsuke Nagashima's "wifi: ath10k:
WCN3990 station fixes for failed connections" v2 [1]. Patch 2 extends
his patch 2 (VDEV_DOWN after VDEV_STOP for a station vdev that never
came up) to every station vdev, so it replaces his was_up flag.

Patch 1 completes the key installation on the WMI-TLV event, so the
key removal no longer times out. Patch 2 brings a station vdev down
after the stop instead of before it, as Qualcomm's own driver does.

Tested on a OnePlus 6 (sdm845, firmware WLAN.HL.2.0.c8-00050) with [1]
and this series backported to an sdm845-mainline 7.1-rc1 based kernel:
normal disconnects take the vdev down once after the stop, without the
key removal timeout. Aborted connection attempts still get the down from
[1], Wi-Fi reconnects normally and the firmware did not crash. 20
minutes of suspend after a disconnect: modem asleep 81 %, 18-20 mA. The
same WMI command order has been in daily use on this phone since
October. On ath-next the series was build tested (W=1, arm64 and
x86_64). I could not test other chips.

Tool use: the analysis, the code and the commit messages were
written with an LLM coding assistant (Claude Code). I reviewed all
of it and tested it on my phone as described above.

[1] https://lore.kernel.org/linux-wireless/20261209-ath10k-series-v1-send-v2-0-d46cc978b62e@nagashi.ma/

Michael Auer (2):
  wifi: ath10k: wmi-tlv: complete key installation on the WMI event
  wifi: ath10k: stop a station vdev before taking it down

 drivers/net/wireless/ath/ath10k/core.h    |  2 --
 drivers/net/wireless/ath/ath10k/mac.c     | 35 +++++++++--------------
 drivers/net/wireless/ath/ath10k/wmi-tlv.c |  1 +
 3 files changed, 15 insertions(+), 23 deletions(-)


base-commit: 3a63af4482e09a10b0084e6b0d974f3767247e61
prerequisite-patch-id: 4dfd342fc7ee55af8144dc34edc276ef8a683b1f
prerequisite-patch-id: 5ff7af6db7261bc57a77ad1de5498360d0e6acef
-- 
2.43.0


