Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D07606A31A
	for <ath10k@archiver.kernel.org>; Wed, 23 Dec 2026 16:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PXxbSvB9;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=hJ26FIAx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=higpcRZSVFMhD0j2B+jWvoJT4e45wXSEnjlfThezuyI=; b=PXxbSvB9C+JzYQjtWuP3we3d43
	ZPK46bafQGXyqkvLzkamO+4xkUEV7InIPkGM4mR/oZ7mGLwQwbGB0laP3GuFbQRvGG5h/YMuFO9MR
	8tl9JE7wz/UdkSdza8EP7o3YltNOSZw60Q82prYPXgcGCkmaA8h5jseu121hfMjBCeYCrZ29Uep3O
	HEEtt3kDcoDi0fHReWfKt3MyfSVvPbz4HPR5fjARME3rKEorMf6k3SESgFDOsS5lm1pQqB4hjZ5cA
	eYwWGbWayXuuDtPkouTwmQgxjtzGxLSL70hm1onHptIzcNgIP7/96r8MpydFHEkDaAQFZQV+3VD7b
	ugBL7yCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOuX-0000000Dm2E-3EMq;
	Wed, 23 Dec 2026 16:09:53 +0000
Received: from mxd-1-a11.seznam.cz ([2a02:598:128:8a00::1000:a11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOuT-0000000Dm0o-1LQb
	for ath10k@lists.infradead.org;
	Wed, 23 Dec 2026 16:09:51 +0000
Received: from email.seznam.cz
	by smtpc-mxd-5dbf88b787-cbvv8
	(smtpc-mxd-5dbf88b787-cbvv8 [2a02:598:128:8a00::1000:a11])
	id 6fef233c911b91966f61ad24;
	Wed, 23 Dec 2026 17:09:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1798042163; bh=higpcRZSVFMhD0j2B+jWvoJT4e45wXSEnjlfThezuyI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=hJ26FIAxZKMX1TVJiLC04rjfGRleLRvu5OQTiH+mlx0RaYFz9Ta+yUBu7UdKNY1S3
	 F7dEjQIwKhVEdGPjrkCBEWgcYGocQDWqR2Aq7kLai91wEGIxoemJG/M61TaR5mDckL
	 XZQm6b7VF5pnv3Rd8WQNoDJGXxYWNFCM56cN96+uTvyScAr7eIQL1U85e25p40uAL+
	 VO7CubSOfmSedFz3+Bk2lY2VOUVy9974PNe3Xv/P1BJlQP2BicgV2bpqh6elR7+j0i
	 VmyH4GvDyy3ioqqz8NsOVqzt8wQy7pNjWPduHXWljiB7h/L5xHwyqb9GetPW3GiayM
	 gzUCDMjd1FNZw==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-5dfd47847-k67kg (szn-email-smtpd/2.1.9) with ESMTPSA
	id 85229a5d-475c-4b61-8c4d-d8ede4f2c382;
	Wed, 23 Dec 2026 17:08:57 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org,
	loic.poulain@oss.qualcomm.com
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	mick@yoxcu.de,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v3 0/5] wifi: ath10k: make USB support work for QCA9377
Date: Wed, 23 Dec 2026 17:08:29 +0100
Message-ID: <20261223160835.23435-1-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_080949_814836_218C5CCA 
X-CRM114-Status: GOOD (  11.29  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ath10k USB support has been marked as experimental and incomplete
since it was added. This series makes it work for modules based on the
Atheros QCA9377-7 chipset like 8devices Blue Bean or SparkLAN
WUBQ-159ACN.

The main obstacle is that the firmware of a QCA9377 USB target can be
started only once. It does not accept BMI commands while running, and
the only way back to the boot loader is a cold reset, which makes the
target leave the bus and enumerate again as a new device. Patch 3 keeps
the firmware started during the registration running until the device
is unregistered and resets the target instead of restarting the
firmware in place.

Patch 1 fixes key installation timeouts and is not limited to USB.
Patch 2 fixes WMI command failures during the driver unload. Neither
depends on the rest of the series.

Patch 4 adds the USB device ID for QCA9377-7, whose hw_params have
already been merged, and patch 5 removes the experimental status.

Tested on QCA9377 hw1.1 USB with the firmware version 0.0.0.111.

Changes in v3:
- Rename install_key_wmi to has_wmi_key_complete and comment the HTT
  completion, no functional change (patch 1)
- Mention WCN3990 and the 10.x firmware in the commit message (patch 1)
- Add review and test tags

Changes in v2:
- Complete key installation on the WMI event for all buses and stop
  completing it on the HTT security indication once the event has been
  seen (patch 1)
- Use ath10k_is_usb_bus() instead of a new bus_params field (patch 3)
- Add a comment to ath10k_core_unregister() (patch 3)
- Drop the hw_params patch, already merged
- Add review tags

Tomas Paukrt (5):
  wifi: ath10k: complete key installation on WMI event
  wifi: ath10k: usb: set soft_unbind
  wifi: ath10k: usb: start the firmware only once
  wifi: ath10k: usb: add device ID for Atheros QCA9377-7
  wifi: ath10k: usb: remove the experimental status

 drivers/net/wireless/ath/ath10k/Kconfig    |  5 +-
 drivers/net/wireless/ath/ath10k/core.c     | 36 ++++++++++++-
 drivers/net/wireless/ath/ath10k/core.h     |  9 ++++
 drivers/net/wireless/ath/ath10k/htt_rx.c   |  5 +-
 drivers/net/wireless/ath/ath10k/hw.h       |  1 +
 drivers/net/wireless/ath/ath10k/mac.c      | 12 +++--
 drivers/net/wireless/ath/ath10k/testmode.c |  6 +++
 drivers/net/wireless/ath/ath10k/usb.c      | 59 ++++++++++++++++++++--
 drivers/net/wireless/ath/ath10k/usb.h      |  1 +
 drivers/net/wireless/ath/ath10k/wmi.c      |  4 ++
 10 files changed, 127 insertions(+), 11 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.43.0


