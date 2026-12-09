Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECB8606A339
	for <ath10k@archiver.kernel.org>; Wed,  9 Dec 2026 13:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iule69Ru;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U4MY5V2d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yyf/COwO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jMXaXTaRoOOkx9EyVxqBakKzOaIF2SHo9pxdipZj+aQ=; b=iule69RurEm8wM
	LoW42hHx26ILDQZ0IYdukDuifL4eKOac1CvdHj/sJwGxnxyXutU7Q0zEfZMn/1M9EbCZtQ7kc1VGL
	3TmC9ShStzrCmqqHYrviYu1nMpqmVElqZh71bjnwQU/jqCNbmOeQk9wR27cXCOQMVa7lcxWWg57y7
	EDjL5rcWVFLUJB8VyTWDGPrrlAI5SCch2uPZBsf1YSFyFMbDGUffIRe21ilPtNObCmZEQgjnjyhAL
	F4U7BxKcoZtUSi8giyv3HCK5VVLuK6YMGw9Lns2O9nSxgASNYxoR4AknwaZZ3ZTHaE2rzWcW0lGaw
	UlPR66UJ2GFm6bPlsGbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHjy-0000000C7st-0iWD;
	Wed, 09 Dec 2026 13:29:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbHjv-0000000C7qy-1A7B
	for ath10k@lists.infradead.org;
	Wed, 09 Dec 2026 13:29:48 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASk4T2234372
	for <ath10k@lists.infradead.org>; Wed, 9 Dec 2026 13:29:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jMXaXTaRoOOkx9EyVxqBakKzOaIF2SHo9pxdipZj+aQ=; b=U4MY5V2dfZT8rgcz
	s17BCq+uoFwGQbKtSNL6ZSnNsgo6+Cy+rV1luRHU3NeMecA/6BMcw8LBON99CMx6
	QeQOQWPiVZNMmEOCWR2KkIqYOF3xxZ7E02Bk8zCMvoXL7AHqsDBI/yjdTPrk5PHl
	2sGPSZLZ66gmOiKwXKKg7QHeof6VA0ZFdhdo08/CaXvLhfjoCnEfyzYPkzKDCmPf
	47Jb6nW7B/6MURehfhnnKQN4k7ueP+wiZSSk273xcNl21T8RemCD2smFNN+GHB7S
	xkD2ZAyt1csiR744EYHAZ6JYVoAvZre8NLVVZ4nVV/KPDhkDTfZSh11v+9xjAMYN
	dwTwYg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcjd4b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 09 Dec 2026 13:29:45 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e5b2b411cso22333331cf.2
        for <ath10k@lists.infradead.org>; Wed, 09 Dec 2026 05:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822985; x=1797427785; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMXaXTaRoOOkx9EyVxqBakKzOaIF2SHo9pxdipZj+aQ=;
        b=Yyf/COwOzrsT0EXy+BlggKecoFgB4TAWYpHaxgsoOUQrQij+sS903iLbTLzSFFhnyJ
         Oe63BHsdvAZ3gZr2NotrhZI4UyWL8y5u9joRlxKraXlS0OEfaLh592uQx+4h9f2Lz5Ul
         xwrxF6qmgKSSBGE8F/d/arAr5yhTa5N9jGJ22WjGPm8ClofCiolY/lCIRUdgp0/vXpOS
         IzddvSRKvwYD5WxANx6l2F6bHMU3ZaGBKxLjZZPcd9ILuPYZkIdLMAJdpubzIlJAGi9z
         lHSM37kAXK7X7n2oRjy+jbOZnJpVgcRtZKnvH+3YNtdKKLOmY+C+BNTHq0jV8aGvO/j7
         iPmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822985; x=1797427785;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jMXaXTaRoOOkx9EyVxqBakKzOaIF2SHo9pxdipZj+aQ=;
        b=XQyENHtk4UAfubBvFgERHAcGJe0cCdM5kk/oE3gcR0W0Ol0om88yl2Ylfyk0kdruf+
         LkedqiqvTFm8mcNqAUVHT2Aw3QFdf3qpSXIMSjSPYzUK+qkBRk2flS/x59/8/dIpz8Wp
         IxiDHJybtLG4u4YHl6SlGjfPEa1YLJ+jKFp+dt15hL6AQbGEOSJSHd8H7XOmMNrBUEvI
         Ka2C6zA3D4JY2AYOXFbsI+FSlKLqP4noP9LhkdLLVMauYENLNOZDLz3mtDZ0R66b1coR
         iS8sjirOV6mdfYylo+pNmi35oMKHzTq/gXugQb5qk52uIxavVf3iYRyLAqpIaoTEs2sV
         d3lw==
X-Forwarded-Encrypted: i=1; AL+hErHb8ZFZzsu+tNxpwHh57/UzlGE7IJlwBPsAdhHzyDXIuwFZQ82QLm1Iw8sFr3FU24sRFBzLsps=@lists.infradead.org
X-Gm-Message-State: APuU4Z9cP9YJTuBXnYAIK2G4nu45XAaEs0WLn66y5zc3GhgTGH5AWZ2v
	lVOcxnmJmNmiz0AY/acWk0O8Sva5ZQ7xyr1ykIjhBpEzTeaX7/p9xpmjqTHQdlasJQyNmb1kE8c
	MPZgx/AXUJi60p5PtBUYGsw263jwlY6PHWCjYpKph+aBcfmgHlP7dDqmRgFlhBT+Y
X-Gm-Gg: AZFdTZdb+SwMAuKv+p9p15hIl9FfWIR0OvzeLQf9hq9yb820subVTO79OVTiKGRmKCq
	cv3XyIgFTX/jDakKzq2V1EWfLNTc0VEVY4KEdaeMrjajfEFP4c5oMFFz0/Goq/ksS5LgWFk3Me9
	4Yy389IMAICQ9077J8T1xlpPzJMe9eZAD4E+BrC6kF/+Nx8JBcS2qbNDHoe3XyVQ4LiK+MW4FOm
	kcI/RU5b5Bwsaq+qNzsvU3YCpnGGbdIK0Shg5daGNy9cLhiHr5orVK/lgOSRhtbFeAq/hQm1DcS
	/FnTKw3RhxhjsprNE9KKoLRkpR/omTdPLrJd7VrMiFF9liBwjggs3aW+15jPdhrfWcs3cpMTL8v
	vCq6lyt1HVVCBNA6DyU1Jg1cM5Pfn20otGgB0LhAvhNkUdQZ8etkGCcfz/CMrvz8Y4zdX2qfzAA
	XOYutfstzLdVjEDF/ZCVzlioxVjLxa96eBG69rYOLpIQ117JqVf4a+MjrMZQkRIJDVTqvEAzdpP
	psayOqMQWD/1WqUkNXjqbDjAksC
X-Received: by 2002:a05:622a:1f06:b0:55c:6d3d:b688 with SMTP id d75a77b69052e-55e7d6b85f2mr34163421cf.0.1796822984875;
        Wed, 09 Dec 2026 05:29:44 -0800 (PST)
X-Received: by 2002:a05:622a:1f06:b0:55c:6d3d:b688 with SMTP id d75a77b69052e-55e7d6b85f2mr34162711cf.0.1796822984141;
        Wed, 09 Dec 2026 05:29:44 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f23d5b5sm46110225e9.4.2026.12.09.05.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:29:43 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:36 +0100
Subject: [PATCH v16 2/2] block: implement NVMEM provider
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-block-as-nvmem-v16-2-da95d4f75e18@oss.qualcomm.com>
References: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
In-Reply-To: <20261209-block-as-nvmem-v16-0-da95d4f75e18@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: DuaZHqh39gXmClt49NZ3g_xioyEnBvwv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX40JvXnFP7HVq
 NFAtD89eGaptOpSh3mvm4gzngv87JP6UcxOAAX8wRUL9XQEHcw3YD+xkWqJz/Xijp+g7AZ7Hi6V
 m6eAj2VTK5vPEGRxi8rH5DRuYmWGOtc=
X-Proofpoint-GUID: DuaZHqh39gXmClt49NZ3g_xioyEnBvwv
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b1957c9 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=VT4XjZGOAAAA:8 a=tfOvsPX-sqMvlN_Jc7wA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=6CpsfURP9XNmmWg3j1mJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX8iYfIRFMYwbs
 SQTbY4bJBjBxcCzUYjf2pw/dK6NliIqWvVR/YxnzADNB/kGMdhj0P2M0K1VlZRWoFrTc05vGUYk
 lXnKBFWrhYpH+zA9jnjQntp9K05QzCprNtlW6OFT1CERX4LvTVkTVRtGgsy3a0Ktil5bmSoW5wj
 n9TT0wmy9VmRV1QAqi/3i6qmTzUF8a58FkGCSsYcPuKJQVYuyVhWK5oBiO9621dckNI+fVy84Uf
 vfDc771skkQi868Uc9RARJ5aKXPEJ8qIlyzG3XA3DUicKUYyCUFHuB8x5xsL/+iJKJtr7/7kMfk
 /AC11/k58Lxkwr75oscWlquXM9Ac8Uu/RCNop9oRL0W6bgGreA/XgrvI/3QOie2B1nDb6WCbJE5
 7uOj0GoSEmyj5s/RNaUZNzi5RDDjsDANHD8TqAFsv77Eg3Po4y+HQFnnO6bP89olB07XjP5MfIF
 WS2Bm9ELIkyMoNvrTYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_052947_461227_C73CFD68 
X-CRM114-Status: GOOD (  34.25  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
node). It is a read-only side channel onto a block device that stays fully
usable in non-exclusive mode. Consumers looking up a cell before the
provider shows up get -EPROBE_DEFER from the NVMEM core.

Exclusive openers are turned away with -EBUSY, a device described as an
NVMEM provider is not a filesystem, md or dm member. The whole disk
overlaps every partition, so an NVMEM on a partition also refuses
exclusive access to the disk.

Reads go directly to the device with bdev_rw_virt(), rounded out to the
logical block size, as serving them from the page cache would require the
inode and mapping invalidate locks and a stable block size that only an
opener can guarantee. That also rules out kernel_read(), which needs a
struct file and so an open of the block device, taking disk->open_mutex,
and possibly deadlocking with NVMEM registration and removal.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 MAINTAINERS               |   1 +
 block/Kconfig             |  11 +++
 block/Makefile            |   1 +
 block/bdev.c              |  12 ++++
 block/blk-nvmem.c         | 175 ++++++++++++++++++++++++++++++++++++++++++++++
 block/blk.h               |  14 ++++
 block/genhd.c             |  13 +++-
 block/partitions/core.c   |   5 ++
 include/linux/blk_types.h |   4 ++
 9 files changed, 233 insertions(+), 3 deletions(-)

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
index e0a3dbb06837f0e82016cd531264e7d55cfddc23..357c5d721868ab4f3acddb9cfc150556c59fe3d3 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -994,6 +994,8 @@ int bdev_open(struct block_device *bdev, blk_mode_t mode, void *holder,
 	if (!try_module_get(disk->fops->owner))
 		goto abort_claiming;
 	ret = -EBUSY;
+	if (holder && bdev_overlaps_nvmem(bdev))
+		goto put_module;
 	if (!bdev_may_open(bdev, mode))
 		goto put_module;
 	if (bdev_is_partition(bdev))
@@ -1002,6 +1004,11 @@ int bdev_open(struct block_device *bdev, blk_mode_t mode, void *holder,
 		ret = blkdev_get_whole(bdev, mode);
 	if (ret)
 		goto put_module;
+	/* the partition table may have been rescanned by the get above */
+	if (holder && bdev_overlaps_nvmem(bdev)) {
+		ret = -EBUSY;
+		goto put_bdev;
+	}
 	bdev_claim_write_access(bdev, mode);
 	if (holder) {
 		bd_finish_claiming(bdev, holder, hops);
@@ -1036,6 +1043,11 @@ int bdev_open(struct block_device *bdev, blk_mode_t mode, void *holder,
 	bdev_file->private_data = holder;
 
 	return 0;
+put_bdev:
+	if (bdev_is_partition(bdev))
+		blkdev_put_part(bdev);
+	else
+		blkdev_put_whole(bdev);
 put_module:
 	module_put(disk->fops->owner);
 abort_claiming:
diff --git a/block/blk-nvmem.c b/block/blk-nvmem.c
new file mode 100644
index 0000000000000000000000000000000000000000..6ee58aa0d06953c9bb3a7a62d076043eb3891849
--- /dev/null
+++ b/block/blk-nvmem.c
@@ -0,0 +1,175 @@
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
+ * The NVMEM device is a read-only side channel onto a block device. It never
+ * opens or claims the device, so non-exclusive users keep working. Exclusive
+ * access is refused while the NVMEM device exists (-EBUSY).
+ */
+
+#include <linux/bio.h>
+#include <linux/blkdev.h>
+#include <linux/device.h>
+#include <linux/nvmem-provider.h>
+#include <linux/of.h>
+#include <linux/slab.h>
+
+#include "blk.h"
+
+static int blk_nvmem_reg_read(void *priv, unsigned int from,
+			      void *val, size_t bytes)
+{
+	struct block_device *bdev = priv;
+	unsigned int bsize = bdev_logical_block_size(bdev);
+	size_t bufsize = max_t(size_t, bsize, PAGE_SIZE);
+	loff_t size = bdev_nr_bytes(bdev);
+	loff_t pos = from;
+	void *buf;
+	int ret = 0;
+
+	if (bytes > size || pos > size - bytes)
+		return -EIO;
+
+	buf = kmalloc(bufsize, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	while (bytes) {
+		loff_t start = round_down(pos, bsize);
+		size_t offset = pos - start;
+		size_t len = min(bytes, bufsize - offset);
+
+		ret = bdev_rw_virt(bdev, start >> SECTOR_SHIFT, buf,
+				   round_up(offset + len, bsize), REQ_OP_READ);
+		if (ret)
+			break;
+
+		memcpy(val, buf + offset, len);
+
+		val += len;
+		pos += len;
+		bytes -= len;
+	}
+
+	kfree(buf);
+
+	return ret;
+}
+
+/*
+ * Test whether claiming @bdev exclusively would conflict with an NVMEM device,
+ * the whole disk overlaps every partition, partitions do not overlap each other.
+ */
+bool bdev_overlaps_nvmem(struct block_device *bdev)
+{
+	struct gendisk *disk = bdev->bd_disk;
+	struct block_device *part;
+	unsigned long idx;
+
+	lockdep_assert_held(&disk->open_mutex);
+
+	/* Is the part already exported as NVMEM or part of a NVMEM disk? */
+	if (bdev_is_partition(bdev)) {
+		part = xa_load(&disk->part_tbl, bdev_partno(bdev));
+
+		return (part && part->bd_nvmem) || bdev_whole(bdev)->bd_nvmem;
+	}
+
+	/* Is there an NVMEM anywhere on this disk? */
+	xa_for_each(&disk->part_tbl, idx, part)
+		if (part->bd_nvmem)
+			return true;
+
+	return false;
+}
+
+/* Register @bdev as an NVMEM device if the device tree describes it as one */
+void blk_nvmem_add(struct block_device *bdev)
+{
+	struct device *dev = &bdev->bd_device;
+	struct device_node *np = dev_of_node(dev);
+	unsigned int bsize = bdev_logical_block_size(bdev);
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
+	/* Reads are done in whole logical blocks, both ends must be aligned */
+	if (!IS_ALIGNED(bdev->bd_start_sect << SECTOR_SHIFT, bsize) ||
+	    !IS_ALIGNED(size, bsize)) {
+		dev_warn(dev, "not an NVMEM, not aligned to the %u byte logical block size\n",
+			 bsize);
+		return;
+	}
+
+	if (bdev_whole(bdev)->bd_holders) {
+		dev_warn(dev, "not an NVMEM, block device is already claimed\n");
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
+	bdev->bd_nvmem = nvmem;
+}
+
+/*
+ * Relies on GD_DEAD being set before, so that the readers nvmem_unregister()
+ * waits for error out instead of waiting for the queue to be unfrozen.
+ */
+void blk_nvmem_del(struct block_device *bdev)
+{
+	lockdep_assert_held(&bdev->bd_disk->open_mutex);
+
+	if (!bdev->bd_nvmem)
+		return;
+
+	nvmem_unregister(bdev->bd_nvmem);
+	bdev->bd_nvmem = NULL;
+}
diff --git a/block/blk.h b/block/blk.h
index 105fff157bfbd453ae4cfa993e8971ceb36d916e..afeb81f32e5c7d24ff9dbe1690f3ca3be5bfb196 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -839,4 +839,18 @@ static inline void blk_debugfs_unlock(struct request_queue *q,
 	memalloc_noio_restore(memflags);
 }
 
+#ifdef CONFIG_BLK_NVMEM
+void blk_nvmem_add(struct block_device *bdev);
+void blk_nvmem_del(struct block_device *bdev);
+bool bdev_overlaps_nvmem(struct block_device *bdev);
+#else
+static inline void blk_nvmem_add(struct block_device *bdev) {}
+static inline void blk_nvmem_del(struct block_device *bdev) {}
+
+static inline bool bdev_overlaps_nvmem(struct block_device *bdev)
+{
+	return false;
+}
+#endif
+
 #endif /* BLK_INTERNAL_H */
diff --git a/block/genhd.c b/block/genhd.c
index 69204d44adae11eb8bccf5db8d5d5eaa0fa186a8..31418c104c5f17774dfb986f877796dc79530b30 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -20,6 +20,7 @@
 #include <linux/kmod.h>
 #include <linux/major.h>
 #include <linux/mutex.h>
+#include <linux/of.h>
 #include <linux/idr.h>
 #include <linux/log2.h>
 #include <linux/pm_runtime.h>
@@ -407,6 +408,7 @@ static void add_disk_final(struct gendisk *disk)
 	struct device *ddev = disk_to_dev(disk);
 
 	if (!(disk->flags & GENHD_FL_HIDDEN)) {
+		blk_nvmem_add(disk->part0);
 		bdev_add(disk->part0, ddev->devt);
 		if (get_capacity(disk))
 			disk_scan_partitions(disk, BLK_OPEN_READ);
@@ -492,8 +494,12 @@ static int __add_disk(struct device *parent, struct gendisk *disk,
 	ddev->parent = parent;
 	ddev->groups = groups;
 	dev_set_name(ddev, "%s", disk->disk_name);
+	/*
+	 * No driver ever binds to the disk to act as a supplier, so
+	 * attach the of_node only, but do not become the fwnode owner.
+	 */
 	if (fwnode)
-		device_set_node(ddev, fwnode);
+		ddev->of_node = to_of_node(fwnode);
 	if (!(disk->flags & GENHD_FL_HIDDEN))
 		ddev->devt = MKDEV(disk->major, disk->first_minor);
 	ret = device_add(ddev);
@@ -580,10 +586,10 @@ static int __add_disk(struct device *parent, struct gendisk *disk,
  * @parent: parent device for the disk
  * @disk: per-device partitioning information
  * @groups: Additional per-device sysfs groups
- * @fwnode: attached disk fwnode
+ * @fwnode: firmware node describing the disk
  *
  * This function registers the partitioning information in @disk
- * with the kernel. Also attach a fwnode to the disk device.
+ * with the kernel. Also attach the device tree node to the disk device.
  */
 int __must_check add_disk_fwnode(struct device *parent, struct gendisk *disk,
 				 const struct attribute_group **groups,
@@ -732,6 +738,7 @@ static void __del_gendisk(struct gendisk *disk)
 		blk_freeze_acquire_lock(q);
 	xa_for_each_start(&disk->part_tbl, idx, part, 1)
 		drop_partition(part);
+	blk_nvmem_del(disk->part0);
 	mutex_unlock(&disk->open_mutex);
 
 	if (!(disk->flags & GENHD_FL_HIDDEN)) {
diff --git a/block/partitions/core.c b/block/partitions/core.c
index d609c424331b7857ca222fb06e68fc1a71bf47cf..bfe77002ae825a5ad9c66c729e65d3fc02bd065d 100644
--- a/block/partitions/core.c
+++ b/block/partitions/core.c
@@ -290,6 +290,8 @@ void drop_partition(struct block_device *part)
 	xa_erase(&part->bd_disk->part_tbl, bdev_partno(part));
 	kobject_put(part->bd_holder_dir);
 
+	blk_nvmem_del(part);
+
 	device_del(&part->bd_device);
 	put_device(&part->bd_device);
 }
@@ -408,6 +410,9 @@ static struct block_device *add_partition(struct gendisk *disk, int partno,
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


