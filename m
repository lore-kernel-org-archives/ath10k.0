Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C0B606A325
	for <ath10k@archiver.kernel.org>; Tue,  1 Dec 2026 14:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G9xZRbzH;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pd1nUb2j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g/C3WB5Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SeCSsT26+NolHOBKWLZM2krtQ0yerZH1GLA00cEEvVM=; b=G9xZRbzHreYx/A
	3uoR4CdiSQ8p1prSea7eKAKDFwzBggKdrPDUPRN0yKDRtqliGd6JbHZX8DUHSq+MeJm3C+pvp1B4w
	DHIt+ktakposU2MYfGVYQpLdL1Gt5As4tnmW3RAvCnZ0UxSUGtGp8vdkKZxuilgqbkoUIOKfNDmed
	5hhtxdhwPLLUupFPbneECMLrCqYDVWg+XEqv9Pnz/fShRCCED/MUiMMh4p6pVTb7QW+++BDspYNB9
	JSY9JOx/J7mui3OR51pVuiKFbo3TQI2X3QZSuEbwZ3C2bmGWYUiVoZSw5NqTT95Q8xqS8EJcytTbM
	jZ4Z8CYYw1ggnFntkajQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOUG-00000008Lw2-1ILp;
	Tue, 01 Dec 2026 14:05:40 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOUC-00000008Ltb-3iRK
	for ath10k@lists.infradead.org;
	Tue, 01 Dec 2026 14:05:38 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D2PpL1444236
	for <ath10k@lists.infradead.org>; Tue, 1 Dec 2026 14:05:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SeCSsT26+NolHOBKWLZM2krtQ0yerZH1GLA00cEEvVM=; b=Pd1nUb2jY3M4iZ02
	Gb4EojGpmUOHn7pyUsKI2lA4J+8xTASXqmtRUXBcGYJ5BcJxGE6RW1am7Kbxf3bH
	+yiuIsAZ702Axhhnm2M1eU00wiU3O3U7XwD9Nux2gzaM4jtWR9H4xr+uF8Z+uX5x
	c2DLc4h4O9bsdk9ZU7zFUBZtGaeKIlzHfxNPjwEoao+4nwoQZIKSGa/r5I6uqUy1
	L26+tLf5qJUwlXGAL27ME1WJrzxz3gE5CZt9gbGhjrDe7fpolqovrM95lr29rLa6
	HvqxmVgKw9eIS7PHvb/Nct11LMHYObggaqgWyvhoj7fEBXIOWom3jusMBgYLooqc
	c05UFw==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg9abw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 14:05:35 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-677c4ca22c5so17879433d50.3
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 06:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796133935; x=1796738735; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SeCSsT26+NolHOBKWLZM2krtQ0yerZH1GLA00cEEvVM=;
        b=g/C3WB5QXaJNIb027Cyi0bSgcSDVcS6ZUVJPWoGdH/ArWIGmX/7miXfipUxvXVYNLi
         tupMiHcfTujnInNfv6JymK05KQRrjL79hpWQ6PawJkQe1lZqQkxLY6vLaO+Ir51k/muC
         /H25FYesi6kW+VOsXGCYwACzrudZkCieKOvR3EsMcv0mjdgqtBYctJfPmI8OHBD8eq1F
         c1bo4A+wnIOlqS+H/bPI3/EyxPPJ+u/HPlMrpBln9tOsuXiIbjDA7MsL/TaHjs7TeR47
         il5ChVImCfXEpt9iirWppDGXqOAjN51NZ4+gkP2+V0XNE3o2gBJ9EgMb2w4ZQP/47FDL
         lqGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133935; x=1796738735;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SeCSsT26+NolHOBKWLZM2krtQ0yerZH1GLA00cEEvVM=;
        b=FKldz4VpywlP8H0y2d/XgpARmYS7Xsp7RyQL/uqzdBqN202sKw7oQkN2lkLcUTxnbY
         F6zc5AMWeZcgn/N+JdcxRNY4b0G00uv8pOpBHr1w936GDzu3vN1odmI/f73ewWem2iXl
         FhvKGr87Dv/dAzHG7ZMIClzVryGN5/hSt7JSlzWS9vsLsPK409udsTxeu6wvo6ctlzsX
         bquEiOthcy2Qs5DFz8Xxb7fYXLW2uZS8W0EL8S7s48LNLcLb3mIoCkc45EfL4zVq3pQs
         kq5cE0CwPUzDyuqG/ne7HVuTx5K356ClDkkJG3nNE84yGtu376BcsZRXmN+MK/aNHy5H
         7V0g==
X-Forwarded-Encrypted: i=1; AL+hErH3d0mKfDtaxG7cqjKGaK/g+UYzcU/4Qw0GTCKmU02/mmbEfiG46yB3tZbJh4HojkEsGdGrUQ0=@lists.infradead.org
X-Gm-Message-State: APuU4Z8eLGFN/g2O0nFTcEOVzbi00DsQejkLSBaFGl50cKG1f8+HdMAB
	2MN+65bK37MNpVJlr+IKrEl9RE8YKyJ+g6u7hiu8SMn7pj324aH2Aa+7b8ZOKVc8SPxcXM3lTVb
	soORy7z4dUh/WNcJIQcryPJlnSeBvOdvHaOVWh37NAee0GHRtyk/4g/aHwia9BKg1
X-Gm-Gg: AZFdTZd/S4o3LYCP8TLFuwg/7jt1vP59UjDzZ+/cYkwY/Vw+PqfQppaCfztzVjJmHl7
	AsIvF+RQwfAwUNWTVBa/ZskNONed/9zHcvq3ResgHa4Gw941vsmp57oRBdOehvHHBPQMe7FhAGT
	fCV4yvGsHMI8y8TcUPx/BPIFhrlJzWZthA596hanH1/iL16LNHVJkyii9c4rLUPD1SGWjlA37Vc
	LHZmKrhvK5c+o+3z18xTwfMSGH1mBDhwuoatSS7SbG1omlEmX1OWlxU9f1ckfO+ieHNcgRGpskj
	PIG68cwtSXnjTXCObVHRjBzWoc2oOmqXMASVBWw6vV9wet0qphcC3OYeKAhsV4E0cnhKZr15KID
	w4LAvFOeJ/Yd5WAJQTXJ/EAFWmmowC7IMXoeCMmAHG6gDDSMSXtX5XwiH1dY0BKsH91uwMWuPtK
	pqy8D9RCd7t2PQghKvu+ws5Rg9Wigl9iZceHGilRQLdGImlDuhA88DRBC0LAXb1AanWgjA+i+vi
	OHkZLyemCWvHLetldUFVZhknGPN
X-Received: by 2002:a05:690e:484d:b0:67d:ea8d:e437 with SMTP id 956f58d0204a3-67df4442fe0mr10172379d50.73.1796133933418;
        Tue, 01 Dec 2026 06:05:33 -0800 (PST)
X-Received: by 2002:a05:690e:484d:b0:67d:ea8d:e437 with SMTP id 956f58d0204a3-67df4442fe0mr10172304d50.73.1796133932572;
        Tue, 01 Dec 2026 06:05:32 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm538404065e9.3.2026.12.01.06.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:05:31 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:05:25 +0100
Subject: [PATCH v14 2/2] block: implement NVMEM provider
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-block-as-nvmem-v14-2-3a07f4ff246c@oss.qualcomm.com>
References: <20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com>
In-Reply-To: <20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Jens Axboe <axboe@kernel.dk>,
        Johannes Berg <johannes@sipsolutions.net>,
        Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Saravana Kannan <saravanak@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-block@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-bluetooth@vger.kernel.org,
        netdev@vger.kernel.org, daniel@makrotopia.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: krRYVJtcydi527otm3SBMGPOGRW3nbYk
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ed42f cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=VT4XjZGOAAAA:8 a=PlhdpwwxGme58_HcCFAA:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22 a=6CpsfURP9XNmmWg3j1mJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX7qo19Z8rjx3O
 9ie2hODsruEdVxBY8xvYvIHy2hnZBtifanfi5a2aW/VoyoteQmVGm6bx1qpFOTjh7JQC5phaAE3
 0MQDEgfyClrYOA1qtdE+ZujeB4NS3h+r9qUZn68O1NHXeY2j3UA2H2OdaJWB57ok31A8F0qEXIs
 8+zsjOYVfRQF8Q0QU4mNSwl2XH4zFS7xGGSGlFJAMHhrWLdznwvR8JCdBEsdvAxmo5Ak1/RsX68
 kOzjU2i/AXckk/a77Qkem65j9SLLcFjdn2a5vdNqXmULDs8sGHZgKqA0k7t3r3dXlANJLvqJ0FO
 2+EoRMxhZ+usoM6LLNyT/VQsGdk8K25OWcWPYvIvXpSVFWNEeA4gDoqNSgU1hLdYv9UpgHvJvCB
 jLUwC7IJtNfgWWRordDEQY6QQBQuegL9cun3COtn5B/cjLX6lZcIMPz7T0/kQSNlBxoK/F0WP13
 KH941ksdFkRQ6avbCqg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfXxu96IPllc8ps
 SZxJbyE+lBFps8sagZCNjwdh+4Gk4bgv5jMAjEmSspfJcnnqlTtVCPA8sHNqIhYKOWmKTyJbqRc
 Seqi1yu/BV+XM+RorD0GcD5fg70qlhs=
X-Proofpoint-GUID: krRYVJtcydi527otm3SBMGPOGRW3nbYk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_060537_268825_A1934F8F 
X-CRM114-Status: GOOD (  35.29  )
X-Spam-Score: -1.5 (-)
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On embedded devices using an eMMC it is common that one or more partitions
on the eMMC are used to store MAC addresses and Wi-Fi calibration EEPROM
data. Allow referencing the partition in device tree for the kernel and
Wi-Fi drivers accessing it via the NVMEM layer.

NVMEM is registered for a block device whose OF node describes an NVMEM
layout, either via an "nvmem-layout" child or by being a "fixed-layout"
node itself (e.g. an eMMC boot partition associated through its mmc-card
node). In the latter case the NVMEM core populates the layout device on the
block device's own OF node, so that node ends up marked OF_POPULATED_BUS
and shared with the layout device for as long as the block device exists.

The NVMEM device is a read-only side channel onto a block device that stays
fully usable, and it never takes ownership of it. Reads are served from the
page cache of the block device, the same way the partition table itself is
read (see read_part_sector()), so they are coherent with the other users of
that same block device, but the data is only as stable as whatever owns the
block device keeps it.

Going through the page cache instead of opening the block device is what
makes the lifetime of the NVMEM device work out. blk_nvmem_del() runs under
disk->open_mutex (drop_partition()) and has to wait, through
nvmem_unregister(), for the in-flight readers to drain before the NVMEM
device is gone, as it is a child of the block device that is about to be
deleted. A reader that opened the block device would take disk->open_mutex
itself and deadlock against that wait. A read stuck on dead hardware
instead delays the partition removal until the driver times out.

Registering a partition happens under the same mutex, and synchronously
probes the layout driver, which for all in-tree layouts is device tree
parsing plus reads through the same page cache path.

Exclusive openers are turned away with -EBUSY instead, a block device
described as an NVMEM provider in the device tree is not a filesystem, md
or dm member. Openers that do not ask for exclusive access (udev, blkid,
dd, and provisioning tools that do not use O_EXCL) keep working and see the
same data through the shared page cache.

Consumers looking up a cell before the provider shows up get -EPROBE_DEFER
from the NVMEM core and retry later.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 MAINTAINERS               |   1 +
 block/Kconfig             |  11 +++++
 block/Makefile            |   1 +
 block/bdev.c              |   7 +++
 block/blk-nvmem.c         | 121 ++++++++++++++++++++++++++++++++++++++++++++++
 block/blk.h               |  18 +++++++
 block/genhd.c             |   4 ++
 block/partitions/core.c   |   5 ++
 include/linux/blk_types.h |   4 ++
 9 files changed, 172 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index c00d3612c9acf4665bf89376877f1ca883cb1b2a..0527aff11c92291aca50a4e716eca0438a583b28 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20323,6 +20323,7 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git
 F:	Documentation/ABI/stable/sysfs-bus-nvmem
 F:	Documentation/devicetree/bindings/nvmem/
+F:	block/blk-nvmem.c
 F:	drivers/nvmem/
 F:	include/dt-bindings/nvmem/
 F:	include/linux/nvmem-consumer.h
diff --git a/block/Kconfig b/block/Kconfig
index 70e4a66d941ff66ecb0ec34f4f7eff7fd1e4be40..4899ad572c71ffdbb62460d57623216254893ddc 100644
--- a/block/Kconfig
+++ b/block/Kconfig
@@ -209,6 +209,17 @@ config BLK_INLINE_ENCRYPTION_FALLBACK
 	  by falling back to the kernel crypto API when inline
 	  encryption hardware is not present.
 
+config BLK_NVMEM
+	bool "Block device NVMEM provider"
+	depends on OF
+	depends on NVMEM
+	help
+	  Allow block devices (or partitions) to act as NVMEM providers,
+	  exposing factory-provisioned data such as MAC addresses or Wi-Fi
+	  calibration blobs to the drivers that consume them. This is
+	  typically used on embedded devices where such data is stored in a
+	  dedicated area of an eMMC, instead of a separate EEPROM or OTP.
+
 source "block/partitions/Kconfig"
 
 config BLK_PM
diff --git a/block/Makefile b/block/Makefile
index e7bd320e3d6971a8abf584f5de42776bb54e8216..826af86edce4e86eceb06c744e740abd0cab139f 100644
--- a/block/Makefile
+++ b/block/Makefile
@@ -39,3 +39,4 @@ obj-$(CONFIG_BLK_INLINE_ENCRYPTION)	+= blk-crypto.o blk-crypto-profile.o \
 					   blk-crypto-sysfs.o
 obj-$(CONFIG_BLK_INLINE_ENCRYPTION_FALLBACK)	+= blk-crypto-fallback.o
 obj-$(CONFIG_BLOCK_HOLDER_DEPRECATED)	+= holder.o
+obj-$(CONFIG_BLK_NVMEM)		+= blk-nvmem.o
diff --git a/block/bdev.c b/block/bdev.c
index e0a3dbb06837f0e82016cd531264e7d55cfddc23..730a42c6161afadb0cdcae6f9681f5f84afcfee5 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -976,6 +976,13 @@ int bdev_open(struct block_device *bdev, blk_mode_t mode, void *holder,
 	int ret;
 
 	if (holder) {
+		/*
+		 * A block device providing NVMEM cells is not a filesystem,
+		 * md or dm member and must not be claimed exclusively.
+		 */
+		if (bdev_is_nvmem(bdev))
+			return -EBUSY;
+
 		mode |= BLK_OPEN_EXCL;
 		ret = bd_prepare_to_claim(bdev, holder, hops);
 		if (ret)
diff --git a/block/blk-nvmem.c b/block/blk-nvmem.c
new file mode 100644
index 0000000000000000000000000000000000000000..8d29fd338f0b070f30e70aabb80df8be4d4845a3
--- /dev/null
+++ b/block/blk-nvmem.c
@@ -0,0 +1,121 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * block device NVMEM provider
+ *
+ * Copyright (c) 2024 Daniel Golle <daniel@makrotopia.org>
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * Useful on devices using a whole disk or a partition (e.g. an eMMC boot
+ * partition) to store MAC addresses, Bluetooth addresses or Wi-Fi
+ * calibration EEPROM data.
+ *
+ * The NVMEM device is a read-only side channel onto a block device that stays
+ * fully usable, and never takes ownership of it. Reads go through the page
+ * cache of the block device, so they are coherent with the other users of that
+ * same block device, but the data is only as stable as whatever owns the block
+ * device keeps it.
+ */
+
+#include <linux/device.h>
+#include <linux/highmem.h>
+#include <linux/nvmem-provider.h>
+#include <linux/of.h>
+#include <linux/pagemap.h>
+
+#include "blk.h"
+
+static int blk_nvmem_reg_read(void *priv, unsigned int from,
+			      void *val, size_t bytes)
+{
+	struct block_device *bdev = priv;
+	struct address_space *mapping = bdev->bd_mapping;
+	loff_t pos = from;
+
+	/* the device may have shrunk since the NVMEM device was registered */
+	if (pos + bytes > bdev_nr_bytes(bdev))
+		return -EIO;
+
+	while (bytes) {
+		struct folio *folio;
+		size_t offset, len;
+
+		folio = read_mapping_folio(mapping, pos >> PAGE_SHIFT, NULL);
+		if (IS_ERR(folio))
+			return PTR_ERR(folio);
+
+		offset = offset_in_folio(folio, pos);
+		len = min(bytes, folio_size(folio) - offset);
+		memcpy_from_folio(val, folio, offset, len);
+		folio_put(folio);
+
+		val += len;
+		pos += len;
+		bytes -= len;
+	}
+
+	return 0;
+}
+
+void blk_nvmem_add(struct block_device *bdev)
+{
+	struct device *dev = &bdev->bd_device;
+	struct device_node *np = dev_of_node(dev);
+	loff_t size = bdev_nr_bytes(bdev);
+	struct nvmem_config config = {
+		.id		= NVMEM_DEVID_NONE,
+		.owner		= THIS_MODULE,
+		.word_size	= 1,
+		.stride		= 1,
+		.read_only	= true,
+		.root_only	= true,
+		.ignore_wp	= true,
+		.dev		= dev,
+		.name		= dev_name(dev),
+		.of_node	= np,
+		.priv		= bdev,
+		.reg_read	= blk_nvmem_reg_read,
+	};
+	struct nvmem_device *nvmem;
+	struct device_node *child;
+
+	/* skip devices which do not have a device tree node */
+	if (!np)
+		return;
+
+	/*
+	 * Only register devices which the device tree describes a layout for,
+	 * either in an "nvmem-layout" child node or on the node itself, as
+	 * of_nvmem_layout_get_container() looks it up.
+	 */
+	child = of_get_child_by_name(np, "nvmem-layout");
+	if (child)
+		of_node_put(child);
+	else if (!of_device_is_compatible(np, "fixed-layout"))
+		return;
+
+	/* nvmem_config.size is an int, so reject anything that would overflow */
+	if (size > INT_MAX) {
+		dev_warn(dev, "block device too large to be an NVMEM\n");
+		return;
+	}
+
+	config.size = size;
+
+	nvmem = nvmem_register(&config);
+	if (IS_ERR(nvmem)) {
+		dev_err(dev, "Failed to register NVMEM device (%pe)\n", nvmem);
+		return;
+	}
+
+	WRITE_ONCE(bdev->bd_nvmem, nvmem);
+}
+
+/*
+ * Relies on GD_DEAD being set before, so that nvmem readers error out
+ * instead of waiting for the unfreeze.
+ */
+void blk_nvmem_del(struct block_device *bdev)
+{
+	nvmem_unregister(bdev->bd_nvmem);
+	WRITE_ONCE(bdev->bd_nvmem, NULL);
+}
diff --git a/block/blk.h b/block/blk.h
index 105fff157bfbd453ae4cfa993e8971ceb36d916e..94f871c04665937160daa5643e3a15ebc4a14b91 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -839,4 +839,22 @@ static inline void blk_debugfs_unlock(struct request_queue *q,
 	memalloc_noio_restore(memflags);
 }
 
+#ifdef CONFIG_BLK_NVMEM
+void blk_nvmem_add(struct block_device *bdev);
+void blk_nvmem_del(struct block_device *bdev);
+
+static inline bool bdev_is_nvmem(struct block_device *bdev)
+{
+	return READ_ONCE(bdev->bd_nvmem);
+}
+#else
+static inline void blk_nvmem_add(struct block_device *bdev) {}
+static inline void blk_nvmem_del(struct block_device *bdev) {}
+
+static inline bool bdev_is_nvmem(struct block_device *bdev)
+{
+	return false;
+}
+#endif
+
 #endif /* BLK_INTERNAL_H */
diff --git a/block/genhd.c b/block/genhd.c
index 69204d44adae11eb8bccf5db8d5d5eaa0fa186a8..39adc6f5e44cf736161c67e63602249a32b42751 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -417,6 +417,8 @@ static void add_disk_final(struct gendisk *disk)
 		 */
 		dev_set_uevent_suppress(ddev, 0);
 		disk_uevent(disk, KOBJ_ADD);
+
+		blk_nvmem_add(disk->part0);
 	}
 
 	blk_apply_bdi_limits(disk->bdi, &disk->queue->limits);
@@ -708,6 +710,8 @@ static void __del_gendisk(struct gendisk *disk)
 
 	disk_del_events(disk);
 
+	blk_nvmem_del(disk->part0);
+
 	/*
 	 * Prevent new openers by unlinked the bdev inode.
 	 */
diff --git a/block/partitions/core.c b/block/partitions/core.c
index eee954df1ac6ef7dd4f02ad5c9d49aed778bf015..c83227710584a6feb25c8abae3b319cfae9cce5b 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -289,6 +289,8 @@ void drop_partition(struct block_device *part)
 	xa_erase(&part->bd_disk->part_tbl, bdev_partno(part));
 	kobject_put(part->bd_holder_dir);
 
+	blk_nvmem_del(part);
+
 	device_del(&part->bd_device);
 	put_device(&part->bd_device);
 }
@@ -406,6 +408,9 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
 	/* suppress uevent if the disk suppresses it */
 	if (!dev_get_uevent_suppress(ddev))
 		kobject_uevent(&pdev->kobj, KOBJ_ADD);
+
+	blk_nvmem_add(bdev);
+
 	return bdev;
 
 out_del:
diff --git a/include/linux/blk_types.h b/include/linux/blk_types.h
index 644b9528f2749f82df4d014adc0149dc42c986a8..6c442546623e31aae3d4e5c7e64b0b1836ef254b 100644
--- a/include/linux/blk_types.h
+++ b/include/linux/blk_types.h
@@ -15,6 +15,7 @@
 struct bio_set;
 struct bio;
 struct bio_integrity_payload;
+struct nvmem_device;
 struct page;
 struct io_context;
 struct cgroup_subsys_state;
@@ -74,6 +75,9 @@ struct block_device {
 	int			bd_writers;
 #ifdef CONFIG_SECURITY
 	void			*bd_security;
+#endif
+#ifdef CONFIG_BLK_NVMEM
+	struct nvmem_device	*bd_nvmem;
 #endif
 	/*
 	 * keep this out-of-line as it's both big and not needed in the fast

-- 
2.34.1


