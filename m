Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94277606A69F
	for <ath10k@archiver.kernel.org>; Tue,  1 Dec 2026 14:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kvtFugCy;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bix/59UA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BP1fXoEp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Kih1c8dd0QYu4DurFcdn8LmdO+NoUYwWf4FQw1H9xiY=; b=kvtFugCySiAEoVIKFZpsHJqy4E
	HchW9OMmYbDiiyJyXtmcyomtX6xm/goFLQnuJ74K0BRoZ9/5u1zaE6miTUUogPrNpDE9ngq54i9kF
	402hM4+B2Z+L3QW/BPFDVUkbKquDQRQRp099Iz2KfmnyeSNI9d5If6ap2RmQWeObtxtSD1jUL5wUc
	BcB4ZPcExHucOCVx8LFo7I5xUsNsu9ByZ0Y16pY1DKLVBLObl6HMFgBgAiU9dLY/6XuzxnnlEjfcp
	eN8HfFAXAu5DnQ1IhcMDFO0AaG9kst+Bgi6d+LJ2/gffs4lOFUhIV2hjuXvh8Fz3/vwnlunwMyuO8
	meQK2F9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOUA-00000008Lso-03Rq;
	Tue, 01 Dec 2026 14:05:34 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYOU6-00000008Ls4-22Xw
	for ath10k@lists.infradead.org;
	Tue, 01 Dec 2026 14:05:32 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1fYd1722757
	for <ath10k@lists.infradead.org>; Tue, 1 Dec 2026 14:05:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Kih1c8dd0QYu4DurFcdn8L
	mdO+NoUYwWf4FQw1H9xiY=; b=Bix/59UALjgGSBiyXV8wF4D/aIgaU443Mg4aIi
	yWqEQWBjiEZGwsJb1NZ3lASgIRZ2zGlfF0B5ew+/MmkFR4PXbuz6oNKRdTfvu3sX
	tTsCNBHIncqIj6OVXZ1L6VvChY92nQpO+8iuKhxhQQVXfRoDw6I9he7s15J9ToP/
	jTf6bzwN9+ll6thexx605tF0V9VsyU6KyPi0CxGN1k93Hab0WMKlkY8uS09rwsBM
	3a8op98VyOYfAfTOi1x5dvWief7d7nqIZDUezokziZmfNTq+G+OftPIlZEQw+ptL
	KERyvljn6MyYw6I1q4nw6pUWYJj0v0yS12VNVsjL6lKt7Y/g==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkmna-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 14:05:29 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b155f4eb8eso153478257b3.1
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 06:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796133929; x=1796738729; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Kih1c8dd0QYu4DurFcdn8LmdO+NoUYwWf4FQw1H9xiY=;
        b=BP1fXoEp+nFRarujbwPsiWszZOCov0srvkN55hNduO8bfdyR0Xyjq40MtKcdn0xdPU
         Pb2HlFEyKNMrCLLNVXLSccOOLKhVsZwMXGL1j1Hg0DIl6NFvtOSibP+wTrl8eoI0OfPr
         5UJ+bZumpnj9JQHUk88abnCzpkGd1PYDZVRiYlvLNmUuy/MD+jG/mPIRvAYuaxxLfY0F
         Mxz/S8H9TI9IEazpy7S5ru55XmTCgeD25bixXyoIUmTCg2BpNHpJqsac1LxDYN0/2Eqe
         yepfSvOFLeTrHm/eaOl2W0k4iqIrGxBA7/kR0WOnvHsZ9srxvW9rD20q7uYXlyhQfTFP
         KBvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133929; x=1796738729;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Kih1c8dd0QYu4DurFcdn8LmdO+NoUYwWf4FQw1H9xiY=;
        b=u8gfJuuUoL3NGezvJxDHr0DhrVGSwIdJHGTuJmCeoZKZxTki5+E3OC6se6SBrPet1g
         YewWikle3FsqMTinlgKQbmEv2y11Z48T2Pgbu88bOttLTTIRvKamS8IS0E6GgEn9j+wY
         tXWgjQEwXaOYACoDU6yO+4rKrs25euTL3txaEETy28uhJPmapMn11F9yV3zn3XpqAXr5
         MisemUQ/DVoDsMMP5ZyZXQuRT6sfzF3QJvnU75YgHp9zBPcQa0YqdWj++x/EWH170chg
         US5apZsHuH1sjOhL7Z4mL24QVvQdCdEGp4+lmBIH+L3b1b06Uvxi+FGaYcvHR4vlyesC
         x64A==
X-Forwarded-Encrypted: i=1; AL+hErEZMzkedxsGD8+DyMpN4cFFchcp6hpWLg9oFzL40Taiml6Cx5S/I2ruoSoRLfkaTlLyXmJ21VU=@lists.infradead.org
X-Gm-Message-State: APuU4Z/hYwkiQqAMk4HgOsw2GbrDhErmsgmUO4/GLfh8CvMN0zqzqlpJ
	SFTl28u98Z3HN7KqCtr3+UPMxE2z47CMF0e0yHNd45dELC68aLyjd7yVyAVe15Nml5UAwJgK530
	A45Iwqoiquo0s8v7rOq+T0Ss7gVlKBgYlPTyd0uHXisi4BECUuIJrrnRUtWNZX/J/
X-Gm-Gg: AZFdTZd7K2amxs98DIN7iKX4K45Wl88jIx1JBp9S8i6O86Xjz6K75zLmuZsMb8rFuVG
	JmyjeS5uMgDmhlxyu+XaZLSGcrqWMWqBkfaLMdHlIMM+O75qXFwQ3ZDLTABukGRyqzBLegX272t
	uXZt8NIYkoeTWAi50VVAtprulzeA9U4NGSn7X0Q1x0EB4HO1K/lSWkmZfPfFZljYRfS9gAQeewn
	brdHaeWrEhRXQru+Ufw1gJLFwspktznwCp2hds/udFc2qkwvBpW+Ghld5hjxX1wp+FGg5MXI6NX
	3hf4LDkug2v2KC0BGVztH1zfVjiSano45FBuYbRHzn7QAaiyUgoeCNox5CtI2slLSur9qR4xpy7
	ss47UnP4SoLyX01pvU8272T+1lOE2hsc855yYHoLMYzvcOrMzOp96aMUutbNx/CCHz3GNTcG/vv
	yRC2Z/8pOYUk2gGPfrJU5vFmcyvFwHQPYz9PHz5Z6zuu46lLeVSgPmzds9Y+3SQ9J11U9NSECdD
	UWThHYLzDKm1oBJXV3Qra0a64GJ
X-Received: by 2002:a05:690e:1388:b0:679:887f:a2af with SMTP id 956f58d0204a3-67df44fab05mr15846367d50.126.1796133928256;
        Tue, 01 Dec 2026 06:05:28 -0800 (PST)
X-Received: by 2002:a05:690e:1388:b0:679:887f:a2af with SMTP id 956f58d0204a3-67df44fab05mr15846271d50.126.1796133927502;
        Tue, 01 Dec 2026 06:05:27 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm538404065e9.3.2026.12.01.06.05.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:05:26 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v14 0/2] Support for block device NVMEM providers
Date: Tue, 01 Dec 2026 15:05:23 +0100
Message-Id: <20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIACPUDmsC/33STU7DMBAF4KtUWZNqZvzPinsgFk48phFtAw1Eo
 Kp3Z9JNIhmzsWRL/mw/v2sz8WXgqXncXZsLz8M0jGeZoH7YNf0hnl+5HZIsNARkQZNvu+PYv7V
 xas/ziU+t7hR49l2KITay6f3Cefi+i88vMj8M0+d4+bkfMOOyWqVmbKG1MZFiZzBAfBqnaf/xF
 Y/9eDrtZWgWcaZVMeAKhUTpMjpOyaDSXFHUqlgo76JE8WQ9ZgMxKlNR9FYJhaJF0cYhse2Ielt
 RzEZBKhQjSjAMEnXOOUBFsRuFyrtYUTKQZJL6pG2qKG5VHGChOFFUZk9gOEP0FcVvFVUofnmRj
 6yoy70OtZ8OG0VBoYTlRY6CMh5d6nJFQVgZD7asHSyNYRN8R9FIeDVnrS8CmtJZ+pu9FLd3Ont
 XSxjXAiNC+d24NDjrSFHqB/84auNQGTIuHQ42Z5YSB6XoD+d2u/0CD0RlJwQEAAA=
X-Change-ID: 20260428-block-as-nvmem-4b308e8bda9a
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ed429 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=VT4XjZGOAAAA:8 a=EUspDBNiAAAA:8 a=apf0VGGLHbyTFu-UK7oA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22 a=6CpsfURP9XNmmWg3j1mJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX+mw4Qj0mNeWz
 3LuEfkfy9hHJcU3EX8ym4dmSWQeLPgeBFCKK5lQX3FrdCw4erktepuM34R/rwfm4TOIl0Vef4gP
 0ElpvN8bJxu+8F2va5JrNs2tWPrcfac=
X-Proofpoint-GUID: R5HKlA7n9f4-sdoq5uOxvY0uw2U-cYxs
X-Proofpoint-ORIG-GUID: R5HKlA7n9f4-sdoq5uOxvY0uw2U-cYxs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX+jUjdpX0RHI9
 IKNNpovRo/LKyUyurUfm1XuaSFO3wjijjyQvRu0EcilSssqi152UN2FFRfqw+1MuVnPvEP/cp7X
 2uWnqjhiWOXaYI9a/wZQyYAXg62fqYE2DsTnY2ZslsYRZs/zgv0dmBBsc1eNxW2kKf9M2uqqAYb
 mYKSRVuS3t4YgjzZ4X8cJacZXovn5y4ypy0JCQW90nvHTFrQKW1MrK3L1mC2cl1OAPuCohwcGOa
 +i4m+o2o8iO+1AXzi8tG9NN/Ba+xyW04oukhMLaSy3BMtgi4VS6gTeJ3FwpGXt+yuR5lDKBtjQG
 BDrjurmJo/U98EBaJD4o719FZ0SH/QA3j4fGnXOKx4FaEX5TQ42i/wcr3cpqormEnY4XiHpfGI+
 PIJ/XZrH+qXCo+++ljy2oisvJeDP3QRsxb2jD1KmqMeMZR3pV8QYwnY8aoBnt7fIPb3oQIdtsPy
 8DaAI7F3PL5ls3DxD8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_060530_533298_B2628366 
X-CRM114-Status: GOOD (  23.11  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On embedded devices, it is common for factory provisioning to store
device-specific information, such as Ethernet or WiFi MAC addresses,
in a dedicated area of an eMMC partition. This avoids the need for
and additional EEPROM/OTP and leverages the persistence of eMMC.

One example is the Arduino UNO-Q, where the WiFi MAC address and the
Bluetooth Device address are stored in the eMMC Boot1 partition.

Until now, accessing this information required a custom bootloader
to read the data and inject it into the Device Tree before handing
control over to the kernel. This approach is fragile and leads to
device-specific workarounds.

Rather than adding a new NVMEM provider specifically to the eMMC
subsystem, the new support operates at the block layer, allowing any
block device to behave like other non-volatile memories such as EEPROM
or OTP.

This series builds on earlier work by Daniel Golle that enables block
devices to act as NVMEM providers:
https://lore.kernel.org/all/6061aa4201030b9bb2f8d03ef32a564fdb786ed1.1709667858.git.daniel@makrotopia.org/

Note that this is currently limited to MMC-backed block devices, as
only the MMC core associates a firmware node with the block device
(add_disk_fwnode). This can be easily extended in the future to
support additional block drivers.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v14:
- block/blk-nvmem: read through the block device page cache instead of
  opening the device, so that a read never takes disk->open_mutex. This
  also drops the per-read BLK_OPEN_EXCL open, whose only purpose was to
  keep other exclusive openers away (moved to bdev_open). 
- block/blk-nvmem: with that out of the way, register and unregister the
  NVMEM device synchronously again. The v13 ordered workqueue is gone,
  and so is the window in which the NVMEM device outlived the block
  device it is a child of (sashiko)
- block/bdev: refuse exclusive openers of a block device that provides
  NVMEM cells, which is what the per-read exclusive open was really
  meant to achieve. Plain openers are unaffected (Christoph)
- Link to v13: https://lore.kernel.org/r/20261123-block-as-nvmem-v13-0-96ffe1f59332@oss.qualcomm.com

Changes in v13:
- block/blk-nvmem: defer the NVMEM registration and removal to an ordered
  workqueue, fixing the self-deadlock on disk->open_mutex when a layout
  driver reads the device from nvmem_register(), and the ABBA deadlock
  between disk->open_mutex and nvmem->srcu in nvmem_unregister() (sashiko)
- block/blk-nvmem: use bdev_fput() to yield the exclusive claim
  synchronously instead of deferring it through fput() (sashiko)
- block/blk-nvmem: sample the block device size when queuing the
  registration, so that the validated value is the one handed to the
  NVMEM core
- Link to v12: https://lore.kernel.org/r/20261102-block-as-nvmem-v12-0-f4a2a681087d@oss.qualcomm.com

Changes in v12:
- Simplify the series and remove consumer changes (BT/Net) that will be
  submitted separately.
- Link to v11: https://lore.kernel.org/r/20261015-block-as-nvmem-v11-0-f890ac74f87d@oss.qualcomm.com

Changes in v11:
- Rebase on linux-next + resend
- Link to v10: https://lore.kernel.org/r/20260806-block-as-nvmem-v10-0-be598b2a5606@oss.qualcomm.com

Changes in v10:
- block/blk-nvmem: simplify read error handling (Christoph)
- block/blk-nvmem: verify dev_t wasn't reassigned before reading (sashiko)
- block/blk-nvmem: drop __free() cleanup for explicit of_node_put() (Christoph)
- block/blk-nvmem: init static nvmem_config fields at declaration (Christoph)
- block/partitions/of: fix fwnode ref leak on skip/abort/error paths (sashiko)
- Link to v9: https://lore.kernel.org/r/20260730-block-as-nvmem-v9-0-f72935817dbf@oss.qualcomm.com

Changes in v9:
- Add nvmem support for partition blocks, not only disk (Christoph)
- Prevent concurrent exclusive access to the block device on read (Christoph)
- Add comment about nvmem being a side channel for block device access (Christoph)
- Link to v8: https://lore.kernel.org/r/20260703-block-as-nvmem-v8-0-98ae32bfc49a@oss.qualcomm.com

Changes in v8:
- block: Fix bdev->bd_nvmem on registering failure (sashiko)
- net: of_net: of_get_nvmem_eui48() now also rejects all-ones cells (sashiko)
- Bluetooth: mgmt: account for HCI_QUIRK_USE_BDADDR_NVMEM in
  is_configured() and get_missing_options() (sashiko)
- Reword blk-nvmem KCONFIG help text to satisfy checkpatch
- Link to v7: https://lore.kernel.org/r/20260701-block-as-nvmem-v7-0-3fe8205ef0a8@oss.qualcomm.com

Changes in v7:
- Rework bindings/dts so that the eMMC boot partition can be a nvmem fixed-layout
  and not a child of fixed-partition. (Rob)
- Add Support for fixed-layout as the nvmem device node itself
- Remove "block: partitions: of: Skip child nodes without reg property"
  This is no more required in this series and will be submitted separately (Rob)
- Add missing linux/cleanup.h and linux/device.h includes (Bartosz)
- simplify nvmem_register() error path using dev_err_probe() (Bartosz)
- nvmem_device forward declaration to blk_types.h (Bartosz)
- Add hci_dev_get_bd_addr_from_nvmem() kernel-doc for return value (Piotr)
- Link to v6: https://lore.kernel.org/r/20260629-block-as-nvmem-v6-0-f02513dcd46d@oss.qualcomm.com

Changes in v6:
- blk_nvmem_add() returns int, error properly propagated (Bartosz)
- Redundant if (bdev->bd_nvmem) guard removed in blk_nvmem_del() (Bartosz)
- Size guard changed from UINT_MAX → INT_MAX to avoid signed overflow in config.size (sashiko)
- BLK_OPEN_RESTRICT_WRITES removed from blk_nvmem_reg_read() (sashiko)
- Link to v5: https://lore.kernel.org/r/20260612-block-as-nvmem-v5-0-95e0b30fff90@oss.qualcomm.com

Changes in v5:
- Fixed ath10k binding issue + extended commit message (Krzysztof)
- Moved blk-nvmem handling to block core instead of a class_interface
  This allows correct/robust integration with block device life cycle (Bartosz).
- block: partitions: of: Skip child nodes without reg property (sashiko)
- Link to v4: https://lore.kernel.org/r/20260609-block-as-nvmem-v4-0-45712e6b22c6@oss.qualcomm.com

Changes in v4:
- Fix squash issue (dts commit incorrectly squashed) (Konrad)
- Use devres for nvmem resources (Bartosz)
- use __free() destructor helper when possible (Bartosz)
- Fix value return checking for bdev_file_open_by_dev
- Link to v3: https://lore.kernel.org/r/20260608-block-as-nvmem-v3-0-82681f50aa35@oss.qualcomm.com

Changes in v3:
- Fixed missing 'fixed-partitions' compatible in partition (Rob)
- Fixed clashing nvmem cells, document calibration along mac (Sashiko)
- Remove workaround to handle dangling nvmem references after
  unregistering, this is a generic nvmem framework issue handled
  in Bartosz's series:
   https://lore.kernel.org/all/20260429-nvmem-unbind-v3-0-2a694f95395b@oss.qualcomm.com/
- Validate mac (is_valid_ether_addr) before copying to output buffer
- Link to v2: https://lore.kernel.org/r/20260507-block-as-nvmem-v2-0-bf17edd5134e@oss.qualcomm.com

Changes in v2:
- Fix example nvmem-layout cells to use compatible = "mac-base"
- Squash WiFi MAC and Bluetooth BD address consumer patches into the nvmem layout patch
- Fix possible use-after-free in blk-nvmem: bnv (nvmem priv) linked to nvmem lifetime
- Simplify nvmem-cell-names from items: - const: to plain const:
- Factor out common NVMEM EUI-48 retrieval logic
- Reorder changes
- Link to v1: https://lore.kernel.org/r/20260428-block-as-nvmem-v1-0-6ad23e75190a@oss.qualcomm.com

---
Loic Poulain (2):
      block: partitions: of: Attach partition fwnode to the block device
      block: implement NVMEM provider

 MAINTAINERS               |   1 +
 block/Kconfig             |  11 +++++
 block/Makefile            |   1 +
 block/bdev.c              |   7 +++
 block/blk-nvmem.c         | 121 ++++++++++++++++++++++++++++++++++++++++++++++
 block/blk.h               |  18 +++++++
 block/genhd.c             |   4 ++
 block/partitions/check.h  |   1 +
 block/partitions/core.c   |  25 ++++++++--
 block/partitions/of.c     |   3 ++
 include/linux/blk_types.h |   4 ++
 11 files changed, 193 insertions(+), 3 deletions(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20260428-block-as-nvmem-4b308e8bda9a

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>


