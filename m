Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE09C606A68F
	for <ath10k@archiver.kernel.org>; Wed,  9 Dec 2026 13:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HInySZM4;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=Q4S/wATy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ayv1vEDkBJRjxzUv1MwLs+WMZLqKAiBJ63ZTvtZUAVQ=; b=HInySZM4ixQ03q5/z30rdmvsE4
	jQoqcQiv+qDC+GKeFRah2yqFPG2YHt2bk8KaUIkYy1JZ9cQobKjjwLGmLYP4e0NKVgFvdgbxO8+BZ
	C48SmBQ2/3QIo9e/N+EgIetGaA4LnfYLy7f9LHFNsnmcSWOzGcxXXr7+0P3UxE5kA2K1TBH2Wxcox
	LCa3ACiL7LLSJY294V5VLsEjymDCjti7ehabcKFHIHu3h7q7OcJO89QVKgIATEDRj1YFxwtbYiwSb
	zvCiMN6x4rh6j909dJ5RDEZqgvBD9dr+PnV420mOKZzGyEZFIz/lFoDKKSqsdo1h8PMGCWnMm8KCy
	aVN3MsdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHpD-0000000C8qW-21Rc;
	Wed, 09 Dec 2026 13:35:15 +0000
Received: from morty.yoxcu.de ([2a03:4000:4d:ce0:247a:4aff:fec8:b5a6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHp8-0000000C8lv-2Cdf
	for ath10k@lists.infradead.org;
	Wed, 09 Dec 2026 13:35:12 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 54F0A1D87B3F;
	Wed, 09 Dec 2026 14:34:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796823300; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=ayv1vEDkBJRjxzUv1MwLs+WMZLqKAiBJ63ZTvtZUAVQ=;
	b=Q4S/wATyWrWSmrHYTQHeSK4QZXEElV4zdNS4pAKLh107mvvFJQbd+5jZoK5OKVgowv2xPa
	hoO9Qesv1gd8gHQuLy+4r1StYNXyBO1RyaTh9uJw0vvQVe2ftmmTbxGGH8HAr78TAMM+yx
	Ecm0HzqSiVKRk7bb0eE01zyeaOzTEJFat7YA58CaNJ1WuOeJr7pPZAyseP239iE65t0/8i
	zteu0+z1iGh4J9pbZQbVHyyu/2zhn9z38Kdqiv7yhw+GnRK+LQKeMUcgSC0Vhs5BABWB2O
	HRv/nVT9t4XfRHVCDonpGHc7ZV/4oFz4h3o3vFfe0m9hrhdG9LxsJyIO+HGh6A==
From: Michael Auer <mick@yoxcu.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Auer <mick@yoxcu.de>
Subject: [PATCH v3 0/3] wifi: ath10k: Fix WoW wakeups on WCN3990
Date: Wed,  9 Dec 2026 14:34:45 +0100
Message-ID: <20261209133448.1144601-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_053510_824016_284CAFE7 
X-CRM114-Status: GOOD (  10.75  )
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

With WoWLAN enabled, WCN3990 firmware wakes the host on action frames
right after every WoW entry, so the system hardly stays suspended. And
when the firmware does wake the host for a real reason, user space
cannot see that it was a network wakeup.

Patch 1 adds the missing wake reasons, so the debug log names the
action frame wakeups. Patch 2 sets the action frame wakeup filter that
Qualcomm's own host drivers set. Patch 3 reports WoW wakeups to the PM
core.

All are in daily use on a OnePlus 6 (sdm845) since late September,
with an sdm845-mainline 7.1-rc1 based kernel. On ath-next they were
only build tested (W=1). I could not test QCA6174 or QCA9377.
qcacld-2.0, the vendor driver for QCA6174, sends the same command, so
I expect their firmware to know it.

Tool use: the analysis, the code and the commit messages were
written with an LLM coding assistant (Claude Code). I reviewed all
of it and tested it on my phone as described above.

Changes in v3 (review by Loic Poulain):
- Patch 1: new. The wake reasons and the reason number in the debug
  message, split out of the filter patch (v2 1/2).
- Patch 2: build the category map and the spectrum management ignore
  bitmap from the WLAN_CATEGORY_* and WLAN_ACTION_SPCT_* values in
  include/linux/ieee80211.h. The values are unchanged (checked at
  build time), so I did not test again on the phone.
- Patch 3: unchanged (v2 2/2).

Changes in v2:
- Patch 3 (then 2/2): report the wakeup before completing
  wow.wakeup_completed, so the system resume cannot finish before the
  report (found by the sashiko review of v1). Tested again on the
  OnePlus 6.

v2: https://lore.kernel.org/linux-wireless/20261121140135.709615-1-mick@yoxcu.de/
v1: https://lore.kernel.org/linux-wireless/20261120202652.344435-1-mick@yoxcu.de/

Michael Auer (3):
  wifi: ath10k: add WoW wake reasons 28 to 38
  wifi: ath10k: configure the WoW action frame wakeup filter
  wifi: ath10k: report WoW wakeups to the PM core

 drivers/net/wireless/ath/ath10k/wmi-ops.h | 19 +++++++++
 drivers/net/wireless/ath/ath10k/wmi-tlv.c | 47 +++++++++++++++++++++++
 drivers/net/wireless/ath/ath10k/wmi-tlv.h | 41 ++++++++++++++++++++
 drivers/net/wireless/ath/ath10k/wmi.c     | 17 +++++---
 drivers/net/wireless/ath/ath10k/wmi.h     | 23 +++++++++++
 drivers/net/wireless/ath/ath10k/wow.c     | 10 +++++
 6 files changed, 152 insertions(+), 5 deletions(-)


base-commit: 3a63af4482e09a10b0084e6b0d974f3767247e61
-- 
2.43.0


