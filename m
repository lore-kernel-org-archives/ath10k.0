Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71FE606A326
	for <ath10k@archiver.kernel.org>; Mon,  7 Dec 2026 09:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EP0VE1Gw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=LNafAy15;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ktzyezbn;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iUPOkoDm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u8b2HdtQEhf9pj/bTZr9gL7aSy/jjL0zkqa/5dwLUtk=; b=EP0VE1GwZJlYKiWUj79Qwcc7sx
	rEqRJ0D8FG2BeBJThl63FbIHkZUdEX0VHrPh2mL8M0MmirzP+qJoQpNrykVZhrlTpUsaGPxx5dnVR
	B8Da35LByNro58tyRPnNYefZS7NEPkwWjnwucCX1CPF0cZicw0THw8B9k33TvA5Ad32QXdVfLmC0p
	WexGiS4Cs2hTHo8h6uCUMjZXh86sD1ttCinsxT1Uch0Z30t2yrt+NdP1vHC/o9O+9M/iHezCMmZx4
	FUQxkURWd6K17PCB0IoWtsN5ff0DCAWnLG2uzLDybqXFxqZdV9Nw3AT9wDXnnPK+BW5sNlsSEnxMy
	RmRjKsgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUxw-000000055AO-1tpX;
	Mon, 07 Dec 2026 09:25:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUxv-00000005596-1FZN
	for ath10k@bombadil.infradead.org;
	Mon, 07 Dec 2026 09:24:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=u8b2HdtQEhf9pj/bTZr9gL7aSy/jjL0zkqa/5dwLUtk=; b=LNafAy15uz2p54McZM9la/jXkg
	wScY0XqFuFG+S8TILdfMNwcsXlHruuTJdjhx+1V5UBI8F/4Fa8Y3WzYvdZ68vm2xTpfKWSOG7DtHH
	z9XaGTqXiwWQdDBgQlfCfihoRjfMe+hkBsINxRcl30D5qrJ2B3X0F/IEaXChzd6EoKyCiRW2zszyN
	kML3DUyI9MNChd2OeDJxs6EGuPG5vwYFNhSqlW+tdCDMyspKc6yFyMg8VPnZLqPCXta743brXl00s
	UodUYhJgSRTjd8phi6ntvDN6xsP1ebHpCr3ywA/lgK+TWmGtkOvIS2NJkXk5H5Ulsk8lyN1ddUBb5
	KeMNJ7Zw==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUxo-0000000GCxh-2Rca
	for ath10k@lists.infradead.org;
	Mon, 07 Dec 2026 09:24:57 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76juug2321806
	for <ath10k@lists.infradead.org>; Mon, 7 Dec 2026 09:24:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=u8b2HdtQEhf9pj/bTZr9gL
	7aSy/jjL0zkqa/5dwLUtk=; b=ktzyezbnd+ctMQ68gXwnUXGXuuU+k9sP4xNGTp
	It/Yd/stLCa9PrxHQH8+eX+EsybyElPu9osnWzgw4BlyzKoVczDSqF9WsXC/j6DL
	n+3deeH31m+9UV0luZdKskr/AqBUCIl4Bd+fDpDD+0sHZ31qEINzUWZuFw4oxBkV
	xsMrYN/l+KrIGVMXQVdgt+JBSzcjBeb3tSb/7tUzsVUdzs+rL7CNqbPLdSUJ6x6C
	hjxgEab6g3qYfuwtBs8KVzY5eOkXQxkzPbZOqtxt8HgtpAesayjJOxKgxpB3ehj0
	UwmyCRF+OMOu9N8uuL72SUlkD5Duq5z4QPAkmhtmXD0Qa6CA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs6qxm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Mon, 07 Dec 2026 09:24:46 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e0e6de971so587715241.3
        for <ath10k@lists.infradead.org>; Mon, 07 Dec 2026 01:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635486; x=1797240286; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u8b2HdtQEhf9pj/bTZr9gL7aSy/jjL0zkqa/5dwLUtk=;
        b=iUPOkoDmEx/M/rpT42ca4yo0kkPH6C1TVb+5QCHHEOR52XBivKJzQ0K6c7WTmQ4n9+
         5uiy5eBJcbmSHtQyos0jvsCVTIF4feVp4fcpBnExRi79izJX191MpJTQy05503eqfPT9
         u/iqplXTnKbagxnLPHefq4+Zlcbq6AzU1k5yULeo9MEzRgzzPGfGFEHM6aNHXSO+bjMU
         BxBpTjPwe+QR70RECyWbcNLNjXzC77eCn/UAZMAeinIk7mJf0Jy+8ZtI+zm4qmlbSxbH
         SXwxnBc7IH2BJuVyeGhmNdHMYtovChRj5sisCmi4walXWrCvuiEP+iXTzYYQiPWQnaqX
         pApw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635486; x=1797240286;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u8b2HdtQEhf9pj/bTZr9gL7aSy/jjL0zkqa/5dwLUtk=;
        b=rDdiiJwnIpiTwyush/Ukrnl/E3KORjzHGeSGqDdn0PQJPSdO2NA9Wq92pe9HntIgVe
         s2Ua02XLv9z9Ak8W5SJ0RkgdR7whtP7UXCgpN6FvuTH5c/gzhPKT9whfiC3P1rJ7jbz3
         DK+0/EypGWte6Ckd8aoKG1CCs2hPlR8ONbEHuXWXgNXGAJeIztIh6YYEvmpj6/PA7GlE
         b58w2oaK8ubirJuBTRw7kxwP2671BJYkdXayi2iSTakQzA7T8IwIuEX/VeGBq8HoBztC
         CkPUKxkury/g7rtupVyuRszAgCyn3yaRtVGgNx6wiY70NWcCPp0ZCzenqMdvy6daxtBM
         JL5A==
X-Forwarded-Encrypted: i=1; AL+hErHmusrSrTON/pzLW5nrIrKmD9fqrORuFh3nlGKMS3nZbujopHu4qh4ETs62YT96V3FJ9XysBDg=@lists.infradead.org
X-Gm-Message-State: AB4q+uECl/sXkk5FUprpqrPRjZ2lQfnyO0Rtrp1OBRuQBvy3W6YxB8HM
	k9LX4QdjeY+2D7flq/2eBXe0R+E74I/aFZOSg1H0ib6OCkNCuNdj50zpVvRAmnWQjDs296fcqHA
	+ba4bhOrjzmOxEfJwhwozEKtyDWQ25bA9UiJGzG2KaBBMmicm2pwy2gqQuLsB05jbOqS6bexQ
X-Gm-Gg: AZFdTZeTBSu0y5OZu8SCIJ5Np+PfTnyFx5hff8rEgW2lQkQLvb9Wqi67+J0Zvvmaaor
	NjNBj5kewOXiDVZ8nMd4YJvW3Ro4Ocve5zW+hWGHNSQcrBxHQzEjxWzWppPBcOfbejsMAzL6G+a
	xtUtrT7sqlD56uu8s05QKd8/PvrC2S9YQlNdge6j1iKaNsJYBBIa/arxS67pgTZ502B6WbRaCpd
	DzYoMDHIV9CtTEvpse85bDCjkgovekUvxXOXOBZOo5C9L7LS4+dqJAq2zG60UWQuCDZPwn1Wjw6
	hceui5quPvIyC9nhQWQetucyKwJkTLPMuNl/5zQAd/4wVyPcq6bDBDBcxqMbY6byenm2tZM0kqP
	N7DGdgyI4KepHguvs81CBftJcPJCz7Vc9E9MMMh1/BaAhco4O/C+B6lAlwAscELgQqDXIpjcLIJ
	3PevVthEA3Q0nxMdCVIMOIPl7JTFWgswAv1KCYTTWhF+uxdCwCV4y31x7Gq1Gr7a6aFm5pVBzZi
	f4kVZb5V/+N7V0Y+s4Sti2tzrpl
X-Received: by 2002:a05:6102:26d1:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7daec7ff565mr8307422137.14.1796635485604;
        Mon, 07 Dec 2026 01:24:45 -0800 (PST)
X-Received: by 2002:a05:6102:26d1:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7daec7ff565mr8307399137.14.1796635484954;
        Mon, 07 Dec 2026 01:24:44 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm23233691f8f.52.2026.12.07.01.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:44 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v15 0/2] Support for block device NVMEM providers
Date: Mon, 07 Dec 2026 10:24:39 +0100
Message-Id: <20261207-block-as-nvmem-v15-0-3beab20f0f95@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAFd7FmsC/33SzW6cMBDA8VeJOJdoZvydU9+j6sHgmQY1u7RLg
 lpF++4d5wKS416QbIkfePx/Hza+LbwNTw/vw433ZVvWqy7QfXkY5ud8/cHjUnRjICAPluI4vaz
 zzzFv43W/8GW0k4HIcSo55UFf+nVjWf58iN++6/p52V7X29+PD+xYd7vUjiOMPhcyHBwmyF/Xb
 Xv8/ZZf5vVyedTHUMWdDsVBaBRSZRIMXIpDY7mjmEPx0P6LUSWSjygOcjauo9izkhrFqmJdQGI
 /Ec2+o7iTgtQoTpXkGHTUIpKgo/iTQu2/eFUESGdS5mJ96SjhUAJgowRVjHAkcCyQY0eJZ8U0S
 qwnipkNTTLb1LvpdFIMNEqqJwqUjIsYyiQdBeFgIvg2O6jFsEtxoux0eD3nyBcBXevUfiVquHO
 wEkNvwngEjAjtdWMtWGymrPnBfxxzcqgdMtaGkxdhjTgZQz3niBjpkyvHWrHJEMSKkPXzJ879f
 v8HjA3bt0wEAAA=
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX7kFkkcwq6Rzw
 D3Lq8NQ7zxzgTQeds6hAP4n/s23vqw5NIRDMPNmtR6QyfKJujdN7JoSviA8+g5h5uShrybOQhEU
 EutwGfLmywG+8neU/eq2wovkRDRQd6R80EdqifIa6tfPBaQQMNxdfrlZ8qsJSOxW7DAGoY6X68q
 dsKKdLxFp9waCZIa4ZwaexJEMcZbgIJIVNOAoYSY+JCLBvutLbMaVCtdBK6jqmWGlGkQEPPQ+kT
 45uxjXa5u4JZZDWcohvxlwDgNfrtbYxyc1Qn0e5g0SLyJ7+CQpYafU4KoOrCtFBDCEo8bhJC5h5
 m5QFJ2mSRxOXTFKmKS5BSvYnTNIoK+kxAXme0w1FlrdiKRnd/pOTOdQakAjLgDKsdaR67cxS6/w
 c6C5etI1iQsvJzowBLfwDyGfZHO7FBCltp4DmOg42DaazDX4hdJGjtKK80xj6dw8l+dVWXmMzq5
 z6MS4SvzS0jjF8YD+Aw==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b167b5e cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=VT4XjZGOAAAA:8 a=EUspDBNiAAAA:8 a=nS6SbYedgE1Ie_kpN5gA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22 a=6CpsfURP9XNmmWg3j1mJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX1ypivWzJWJoB
 XJZjGgx4rqsIueJjRcX/gl/xcD077bykSmvEp1ZxvbbSjY7dNkRxxVTmKBt4iVoyPmZ6QsrxPSr
 HOx1+aDolXFj7qBkPN1wQX9qXQUZdus=
X-Proofpoint-ORIG-GUID: 3tDq2ZgP5bNADZSdwoa4xs_BdTvr596q
X-Proofpoint-GUID: 3tDq2ZgP5bNADZSdwoa4xs_BdTvr596q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_092454_443858_074C5562 
X-CRM114-Status: GOOD (  26.56  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Changes in v15:
- block/blk-nvmem: initialize the block size of the block device before
  reading through its page cache. A block device that was never opened
  still has the block size its inode was created with, which does not
  necessarily divide the size of the device, and the read of the last
  block failed with -EIO after running past the end of it (sashiko)
- block/genhd: unregister the NVMEM device of the whole disk once the
  disk is marked dead, instead of before the freeze. nvmem_unregister()
  could otherwise wait for a reader that is itself waiting for an
  unfreeze that only happens after disk->open_mutex is released (sashiko)
- block/bdev: test bd_nvmem under disk->open_mutex, the lock it is
  published under, rather than before claiming the block device, so that
  an exclusive opener cannot race the NVMEM registration. bd_nvmem is now
  only ever accessed under that mutex, so the READ_ONCE()/WRITE_ONCE()
  pairs are gone (sashiko)
- block/blk-nvmem: flag the firmware node of the block device as
  initialized without a driver while it provides NVMEM cells. The block
  device owns that node but never binds a driver to it, which left
  fw_devlink waiting for one on behalf of the cell consumers (sashiko)
- Link to v14: https://lore.kernel.org/r/20261201-block-as-nvmem-v14-0-3a07f4ff246c@oss.qualcomm.com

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
 block/Kconfig             |  11 ++++
 block/Makefile            |   1 +
 block/bdev.c              |  16 ++++++
 block/blk-nvmem.c         | 138 ++++++++++++++++++++++++++++++++++++++++++++++
 block/blk.h               |  21 +++++++
 block/genhd.c             |   5 ++
 block/partitions/check.h  |   1 +
 block/partitions/core.c   |  25 ++++++++-
 block/partitions/of.c     |   3 +
 include/linux/blk_types.h |   4 ++
 11 files changed, 223 insertions(+), 3 deletions(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20260428-block-as-nvmem-4b308e8bda9a

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>


