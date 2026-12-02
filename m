Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B74B60A3803
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MOKZ6Gqy;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RkQNo2Sw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MO3fm7j3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ytv5cWIc6Dckd3lf2yg5ngYDm7XEeEwoiRNvr0nDVXY=; b=MOKZ6GqyjcH8/+
	ZKtjMxauq2zcvWSvkCLR5oxIpj5AM00Hhn1YdHd5lIhn1N2YuvyYDOL7ROkIYiOwUdot+HH6JH3F2
	DLXL/KHLiHhzraGWgxep3kIMcP4CZdBB3xKZrhZ+t6FEsipbg6o/BVLLIA4s7pctCEy4uijWrJKSZ
	F20AZ3m53n6BLxO3HjvyFHNc95HZOA9Fd6XyUZUDLykukieqa24lfK2PAirBK1Jp+mIiq3msxI8cG
	Iv3Jszs44Z+cpJE1zbfQdj8B2m9J6AspO2mHMqE/zmzpAS7XXNSLR0hL1GIefWvk5WZhj2TwZs3jy
	EXu/yxdrWgDSCRWHPUzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX8-0000000ALuF-33vp;
	Wed, 02 Dec 2026 06:09:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX6-0000000ALqM-3G1o
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 06:09:38 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22udK23302740
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 06:09:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ytv5cWIc6Dckd3lf2yg5ngYDm7XEeEwoiRNvr0nDVXY=; b=RkQNo2SwQyxTXpf3
	4yo4fFF8Su/owDrfaZtSTmfs6wFi0Wwh9dBssnHkiZnouQMIWd0EntaIatxgWmy2
	TRKgy6obc8vbK/TfCrmktn/6U6ec8dFm2ki+FVhognv8YsGj7XIFvdb/rZwrX8Ux
	7iccVzxUDY5RZG+nyF27/BLA2MYF1V6aMqv7xbBg2i1ASfLhgg+4pk4CuiBwcIj+
	KDi4aXxyCoff4cUlFh23L7g1XGKQGOfnlMBVak53kSVPShIy6E33NHwkkd7xfBsy
	nMZYZmeFrGoPBCiIBaSUvWgvDyUXuiofsHGE592R5J1RTSqBetNiImmr/A3lzCZx
	MWWljw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9hyu0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 06:09:35 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so11795304eec.0
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 22:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191775; x=1796796575; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytv5cWIc6Dckd3lf2yg5ngYDm7XEeEwoiRNvr0nDVXY=;
        b=MO3fm7j3gEmOa9Ht5nlbWPhqc+rrZuZDUjmn3ZeeSBedt8oD0vhO8Yq3yuUJLu0Rsh
         nqyWaN12TlOn8Tr1xKTBBvkMowpxKjxSJ97MmLySgqS8d8pJ+eKYae3CO18vUBzGZ+P3
         NlR+qK4wZ75qVx6yynOuAw5DtZqNxTTB1BGa7A+e2qV3DzFxTx90sZStRiafpN39eyBU
         jzsbtRpDHr1Uw6sDQIVMg9QcLDuc9UpOyn5kfwC2qx5uc8SR3MYdEplrv8Q3Oi70kQVu
         Hw3W6I4Zwkw6Aiyl++r95W8VnfJ5L8UDgwwY2PCu5BcgX86gwk2EB6GHPDjWGbXv+PZf
         YMsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191775; x=1796796575;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ytv5cWIc6Dckd3lf2yg5ngYDm7XEeEwoiRNvr0nDVXY=;
        b=qJJONRYwilAptDKv6/dInO/VF/lKwVJDMcTdDlcv4BmCV51ihKf//GmyFuwj9EnFZz
         twPww0hVUoEXdWE+dr9Nq6T9h0TFJr1f3GZ9tyZDSTmYTqynhAsGG+LQAgONloM8X1zl
         74u0gdw8XyS1hb24Up6TpjiOWF+Ygj+BVGJvf8EM01ld/wCc1NC0OgxAkIPK1OFEmf66
         d2qlmNQ3J6bbcvnbQ7z0MblALbSNVENLfDCubAolAOSwxYj1awNANFhw93HZr42pcBrD
         BYw3kMhYZMecv8r9FQOdkiZH5LBYMFYgehmwihROY40gY/u+KKyBDA2A3JPNPDaz/MEk
         YSlA==
X-Forwarded-Encrypted: i=1; AL+hErHa3F1hpf44hvPUg0JQH6dH4i6H3SqO6ASSl/EUGa/XPs16VYmVDWBX72UNFvcqGBY2mZMPSbI=@lists.infradead.org
X-Gm-Message-State: APuU4Z+g2BxfkjZ9+YEPin5SCp7LAYmj4a5F9MHtc9iVXf5bQLKFnAnS
	RJUGcFgxwbKsCYRMjqHGvjhhSkkzkm9SelpFnu2Q5CkA/hokY5PtrkjjwZhnJ31n2Cbq3MyLEaz
	i0Lu0dYg3l06meKV2GbGFVwWsPMkbhSTVVPRPzAgxK5tjFW9zy9ZKOM/J09IRtR9i
X-Gm-Gg: AZFdTZflP0UENlNgoZII5UWCvFAAlL6mRIsZExqDN4Pj9YbTyJncYOOAgGZRVq2NwCf
	k4XL4TcW/qfU8Ink1oyhiZZhEVi7CCKINGIi7QINTAt+Ev5S29ki72vT162gE45PKtX14hegiu7
	sUAwJohh03jrnZuJCv1vKCziPsfkxJqPEPGMkfAy7TAtC93VSFSp+K1V6aWfA1ZyEcnG+WsjkB/
	eVnuCAyL/Zadq4ge/EWVDgyH1NOn0vD4NfuQSc/+dLEDaW+kRb+ZKba/7iz0ftsGfsruTPrfWc0
	vrpgXwJsFWi/qPl7xIzUAZqrt71p5c9zlhvWvAwCnFZfjf9a5sXQjkHyMbAs6OCd7yD3Pf70lgo
	FM3zNfGASBUZCyRacHTwrLKQituYvWKvINCY7A6oXisG95V9NYhg4ShDqJ4zjbMh/VJeGYy0Ew7
	baxgVwt+p5nUi5uG11oGxDPDpX
X-Received: by 2002:a05:693c:8948:20b0:386:b08e:4b7b with SMTP id 5a478bee46e88-386b08e4e93mr29878076eec.29.1796191774639;
        Tue, 01 Dec 2026 22:09:34 -0800 (PST)
X-Received: by 2002:a05:693c:8948:20b0:386:b08e:4b7b with SMTP id 5a478bee46e88-386b08e4e93mr29878052eec.29.1796191774088;
        Tue, 01 Dec 2026 22:09:34 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:33 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:18 -0800
Subject: [PATCH ath-next v5 09/12] wifi: ath10k: trigger recovery on
 corrupted HTC bundle lookahead
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-9-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=2546;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=7G1VD9fnHojiRQfARctNv6o4ad9dU0jx4Z2/UJ0BJxA=;
 b=wfIIQyeGlJgKB8gmDVx1GFgb6226wjriEPcq5vUeJdX8fdRcVzT0HUcLnLHROd0T+0tUyCokO
 EpHciW5tHjXBz0IWD9y2p4iZBVlviW/nCHGWYMXJ1Em3658G9/Qx76u
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-GUID: JnAewKj9Y75fSfn2DzHbsuns4N3IUkMq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXyTCUeQgds9dh
 TmgRDQbwuIBAaMNdP6kSZG3rjIAceStodYHy7FV3I/M8ffDsVV8RI6LPESqXKf/HwiCUxpIiMnq
 t/eLZhfLtLqfXNRGiNNwM8BMA7Sw/3c=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fb61f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=1mh0D3slpp6jLL18LmcA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: JnAewKj9Y75fSfn2DzHbsuns4N3IUkMq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX3QBjGwHlkM0T
 TUd07q+gQnXT8TmsoZsnLQMg4rYU1rWZ50sBmg8gPgfn6QbEpZr1P72/vbK/NZ6wuB2pKrPiK7B
 gSRWN7EY5APs9NKiCKCg3uwFArrMqH/ly4iW04t/jkkv1/9v5RiX66lSMOegspQcwcVgtFXxv3n
 1MzIWdYOXu5K4jYBlBvlbZYZ36cQsf6aSXSftusFUyfrId3MBnyea8ll4y+KyfpnR2kshl4qYPT
 ohipmR870GmAQseia4sOM3ydu/6eJiyBJpnAPnXPBb3NVsLRqZAO1FYpi7UUWg7nDELjkS1YFW6
 l4kLcFczFATFifsQUM4nZOABE7wP8d6sweVJiPlm0f7EjlfHfh9Fc0aIOmveqQ0j+X08HKbPssH
 T3VTJB3/fxRPZUJRvmYXIEtH0dvmDf6RINRmsFlt2PquxeHegXQh8/tJEpfbS7W7G4gfDpkGrbA
 3xAED0xlpOrKQo4qStQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220936_942628_BA09F6FD 
X-CRM114-Status: GOOD (  13.62  )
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

When firmware crashes, the SDIO interrupt handler may read a
corrupted RX lookahead whose header reports more messages than
ar->htc.max_msgs_per_htc_bundle. The driver then prints errors such
as:

  HTC bundle length 2322 exceeds maximum 32
  failed to allocate a bundle: -12
  failed to get pending recv messages: -12
  failed to process pending SDIO interrupts: -12

The handler returns -ENOMEM without consuming the mailbox lookahead
or checking the firmware-crash CPU interrupt. The SDIO interrupt
therefore remains asserted and ath10k_sdio_irq_handler() repeatedly
processes the same invalid lookahead.

Stress-test logs show that this interrupt storm can continue for
15 to 20 seconds before the firmware watchdog allows the crash
interrupt to be observed and recovery to start. RX remains stalled
and user traffic times out during this interval.

ath10k_sdio_mbox_rx_alloc() already triggers recovery when the
lookahead payload length exceeds ATH10K_HTC_MBOX_MAX_PAYLOAD_LENGTH.
A bundle count above max_msgs_per_htc_bundle is the same class of
corrupted lookahead.

Start recovery as soon as the invalid bundle count is detected so the
HIF is reinitialized instead of waiting for the firmware watchdog.
ath10k_core_start_recovery() does nothing when a recovery is already
pending, which would leave the interrupt storm running, so also mask
the target interrupts.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/sdio.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/sdio.c b/drivers/net/wireless/ath/ath10k/sdio.c
index 748ba6749339..bb2bb885b9da 100644
--- a/drivers/net/wireless/ath/ath10k/sdio.c
+++ b/drivers/net/wireless/ath/ath10k/sdio.c
@@ -497,6 +497,8 @@ static int ath10k_sdio_mbox_rx_process_packets(struct ath10k *ar,
 	return ret;
 }
 
+static int ath10k_sdio_disable_intrs(struct ath10k *ar);
+
 static int ath10k_sdio_mbox_alloc_bundle(struct ath10k *ar,
 					 struct ath10k_sdio_rx_data *rx_pkts,
 					 struct ath10k_htc_hdr *htc_hdr,
@@ -513,6 +515,9 @@ static int ath10k_sdio_mbox_alloc_bundle(struct ath10k *ar,
 			    "HTC bundle length %u exceeds maximum %u\n",
 			    le16_to_cpu(htc_hdr->len),
 			    max_msgs);
+		ath10k_core_start_recovery(ar);
+		/* Prevent IRQ storm. */
+		ath10k_sdio_disable_intrs(ar);
 		return -ENOMEM;
 	}
 

-- 
2.34.1


