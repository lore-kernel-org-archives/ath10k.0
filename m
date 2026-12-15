Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2ACF606A31F
	for <ath10k@archiver.kernel.org>; Tue, 15 Dec 2026 20:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h77JoiLO;
	dkim=pass (2048-bit key, unprotected) header.d=email.cz header.i=@email.cz header.a=rsa-sha256 header.s=szn1 header.b=QIbV+/5a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sINmU79UFCxvOr+D3Kpgm7ukqyWSI0UOdaO9wI4DZVw=; b=h77JoiLO7aovZgu9GdvEfNOqSt
	DsiJMUXRoHh4dkhr9+Pu1piQb/69O5cqoMwr3GHg0uqXrBGVG1YtuEMxsdxicYX7v+KD47Tslo5kR
	NkLlFdpxjnHlPWYywcLt8xVajmoTolcHT79sirxfUxh4bkrCozEC6H1Kggbz4xXF6IW/Bl17HvoIK
	zFBzdymkOA0rBrU24ihJxYmPepafOSoGjIaLCK0Qhc9/LAjtkXhENAjVwZlastxq+b7le6n8dO9w9
	YkY9LDZ9NkzEj8P4erh5hlma5npWBEjDaK46hISy/5a0Rvh/a35Eia8ujveEcrR4cdaJaKU16qHY2
	Q6hqak9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZSt-0000000BajG-3Lxp;
	Tue, 15 Dec 2026 20:49:39 +0000
Received: from mxd-2-a10.seznam.cz ([2a02:598:64:8a00::1000:a10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZSq-0000000Bah0-0BHk
	for ath10k@lists.infradead.org;
	Tue, 15 Dec 2026 20:49:38 +0000
Received: from email.seznam.cz
	by smtpc-mxd-64cc55b57b-5nwbq
	(smtpc-mxd-64cc55b57b-5nwbq [2a02:598:64:8a00::1000:a10])
	id 64f1f4a69a05460c647f7abe;
	Tue, 15 Dec 2026 21:49:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=email.cz; s=szn1;
	t=1797367743; bh=sINmU79UFCxvOr+D3Kpgm7ukqyWSI0UOdaO9wI4DZVw=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	b=QIbV+/5ae4GWtW7K7KI2dCIpfTxyOHw4EhJKCFNbD3EjLsNoYT6UIM07OoQu+Xa9q
	 mFd8FMy51x7WdC/sKY7Z1t9vwWov4mOZ3RG9IzmWZa+VAt+eXIpqGyzxLjUnqzeZFp
	 QMPjVLwCX3k8XHYLTjJFWLb2EWVabbs2vxXIqUKg30X0sgXKVgESvbcGb84qntN2eH
	 fRcHkM6afcesCs9JmMmiQ9vnYraimG9PXBOVXw0YO98/+zUXmUQzheMNvNngUZTfVU
	 px2OYPjMYuZNmYH5sILsGYk8b0CvXxBgiq6azkp9MRLRy74fpPZaR8voB7/p1IcKdo
	 oESYFOYIXN35w==
Received: from localhost.localdomain (184-143.ktuo.cz [82.144.143.184])
	by smtpd-relay-d844dc688-9l6df (szn-email-smtpd/2.1.8) with ESMTPA
	id 28c9749b-5329-4db2-a85a-cb04edf517b8;
	Tue, 15 Dec 2026 21:48:59 +0100
From: Tomas Paukrt <tomaspaukrt@email.cz>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	loic.poulain@oss.qualcomm.com,
	a.bondar@8devices.com,
	felix@kaechele.ca,
	david@ixit.cz,
	Tomas Paukrt <tomaspaukrt@email.cz>
Subject: [PATCH ath-next v2 0/5] wifi: ath10k: make USB support work for QCA9377
Date: Tue, 15 Dec 2026 21:48:21 +0100
Message-ID: <20261215204826.32040-1-tomaspaukrt@email.cz>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_124936_905731_1A5C0099 
X-CRM114-Status: GOOD (  10.36  )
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
 drivers/net/wireless/ath/ath10k/htt_rx.c   |  3 +-
 drivers/net/wireless/ath/ath10k/hw.h       |  1 +
 drivers/net/wireless/ath/ath10k/mac.c      | 12 +++--
 drivers/net/wireless/ath/ath10k/testmode.c |  6 +++
 drivers/net/wireless/ath/ath10k/usb.c      | 59 ++++++++++++++++++++--
 drivers/net/wireless/ath/ath10k/usb.h      |  1 +
 drivers/net/wireless/ath/ath10k/wmi.c      |  4 ++
 10 files changed, 125 insertions(+), 11 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.43.0


