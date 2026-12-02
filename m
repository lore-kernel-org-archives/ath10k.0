Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776DC60A260C
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iJYjMA7B;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f/vQsJiB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i4aUVd+o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lVc3nyJhmQnyy7pDuMxTtwYNA6G0oO/Ayarl+guJn5o=; b=iJYjMA7BzjQ+sa
	axf0Q7hl61hxyBk1yznGUqgM68arJvKKKzc7GNu7iMqjiRbEgd8NgQftj9fMwPueZsNSRVLrOtAsm
	+Sr80S3ZT6iByBrDR5mQEHQolTVMQALzxs+QfVi9s3CuDz9lz++xeI0JRuWNncVe3I4ZbB0lBb1PQ
	w+cDQK2VNEixjbmZFK5bL+P0BREMG2XMFFBsgwkmW1HlU7T9vQkW9DHqpa93pDBghZKe1po8Am8As
	Un6mGqhHyeC2FaZcsZs/mZKSQjGQY2KABZjT/RaCOIhlfYhekqn6p0jJTQboYPZD8MihNNJgLL+Hi
	TEHLW+R6tozMhHT8CPzQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX6-0000000ALqO-0rdC;
	Wed, 02 Dec 2026 06:09:36 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX3-0000000ALlq-1XRN
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 06:09:34 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uLJF3302500
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 06:09:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lVc3nyJhmQnyy7pDuMxTtwYNA6G0oO/Ayarl+guJn5o=; b=f/vQsJiBaZijUg9x
	OcDwTPNxkgQlgWxfDVNtEpyKhsLNOMGlQ8NcL1ouW8N6VLGA9gdK5OiESIqmxl11
	vN1ynn3aoaRhY6TmZMFKE+qDwscIcBtBR5SpkNgQ0+fatQzbmegofLw0KaU0pned
	YcpHvzHc7ku5FNJHLTrcOQSJknCO6MQIcngYWbGXq4iD0vYzlym0hKu0bhyyE2K5
	YymVLAUtkeMrCdgotaJ5XC2CSxMXrlDqk/Zz65WWJRzFzo2KDc0aQ9vj0pl/qWzw
	BJCXPyBAeNSttNjAmtVw78BpfXDVwQF3/JEk8/pfh2nuC86fF9H+clMJFNpG3Cv6
	PNf9eg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9hytg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 06:09:32 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386b8624cf7so659492eec.1
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 22:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191771; x=1796796571; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVc3nyJhmQnyy7pDuMxTtwYNA6G0oO/Ayarl+guJn5o=;
        b=i4aUVd+oNa56giOBE9r6SMBgkPhV50a2Nl4YU2b8NA5eKI7g5pm1YhPkHLFWu4UnqA
         xIsLZlZe59IknxXiyjXR/jL33AxgfNKqxom4GODA7xmb9tTCxOT2ZiXAzFivLHESfDNL
         8aJeI9tt9TXlnlbMfkCpl6q+uQ6mQPY6AJ2H4rdxCVZLSQ10G9v3UiiqL56ri4xC/0mZ
         wYmwQne2ASuNymmRLdNGa08VLhstppJgwZ8kyKYDDtN+hiqfDtP2rhDir9lLTRu/QZZP
         FhYR7puc4tqJRk5sA3G7oikg1Oribs5Qu0LeHXCAoIBI3fCw8otiNjkFQFcYhiqyNkmR
         MoXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191771; x=1796796571;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lVc3nyJhmQnyy7pDuMxTtwYNA6G0oO/Ayarl+guJn5o=;
        b=DFVy/dkKi2lvgxCGIyB+X6nfUY2suurxDAaYlB96LvkXXHl/8T3LyGc60XcnFvajDW
         vro64O3nmAGnQQj1lVKTdEp64iNpYBLlwT4x4YKQTO9V5y9aYVm4/O4qdfQjzOLxaZkf
         6dEBynD45SX6dDhYl8ZEjTublD++8NW6SsjcUj3ygkjXHhoOhtZzxhpYkWNx1Y7refeK
         Im+lkAWnQ40uyL0WwtcagCSWI5Zdo5HzwGRAHv8CW8ZhLMDw+ieHuJpSCMakQBdjN4Ce
         lLPMGawtYnoYCPXvMEyzaXVNUW458ovEUlaufWWk8oJHpAnmsUkBg2CObQQW2EYDK2kl
         146A==
X-Forwarded-Encrypted: i=1; AL+hErFsZ+8QcZcimSdpzZ7yopCOtfOUf9/6nDL+MmS4RJI5IdWJGwzNIf+nbVuCVC0SczrXm6LsA/k=@lists.infradead.org
X-Gm-Message-State: APuU4Z8V8WkPldYtB1hXvNBzkbXvABCG0QiArUp2Jgvw4kdhBs9cHz4b
	CTZhkMoEfcr6OmnziedtmETpEQqeOL3DfQ2noVGLg2E9+9hHf2FKwWQkPwTLG7qxPNR2yWB7Psk
	Z7oeyZFh7iunAboisZ/Vf4sz7WdylirzXxOu1nxw3PoUwElfYPpFWFjWDi656Adn/
X-Gm-Gg: AZFdTZec2dvQhSRG7f4EwnD89cYXrKfyRCWWK5aFjhIc9tdc9m0vvJv9DkopX1dFh5R
	hT0MTyJmwMVdUZacp8Eu2WRFZnY3tjvwAhmbkV8IMkM6v2RGGHsNrmvThDlYbwMRzhnwKx16JWL
	sqbV/AzIMe5LmX6hZbnU+QhVILEc9BXzgJl767gPvEfwFL8CDMowPFObJLWhQqx7jND4sT3QC/c
	EhBrZMeaiDonxtWX6xyf1RThvJ7RAL1VjihjP8+qVyDgnQP7CgaB2+JnnzuNa1vZsPnwQ8rv6Yg
	w2fT8FZFP8429OQe3INt5C16LebbhBwNFwkjvJ45LegEajWRirLXGtnH76fsw7mY/nlkmiNFWqK
	9lH2kmeOkU95zDuYT2ie0XqMekVdfpMdijpu0WukXXkCAWDdvGgJSdwf9meD+rXCuV2qCfuR3Uc
	zWOCrIY3Qz9VeMhxPnLiFPiYD7
X-Received: by 2002:a05:7300:f68e:b0:369:21a:dcca with SMTP id 5a478bee46e88-3856e9472e8mr37323716eec.10.1796191771284;
        Tue, 01 Dec 2026 22:09:31 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:369:21a:dcca with SMTP id 5a478bee46e88-3856e9472e8mr37323688eec.10.1796191770827;
        Tue, 01 Dec 2026 22:09:30 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:30 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:15 -0800
Subject: [PATCH ath-next v5 06/12] wifi: ath10k: hard-block the radio when
 entering WEDGED state
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-6-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=1449;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=6sBBbCxhXvDEwNCvS/OMJ3287qMoLb9h2Ljyq5awZ4E=;
 b=Lp3GImjyw2xKmpSFJq2aAXf7Z1g/h3UGdii+ED+gREgnfqRUy1n/2Sbc+H2aKfLwYQ/YAuWjF
 OZz/Hfm+B7qAMkIj4LjCntFfhcHMHpVN33RyYxLu7KVaWmHa+hIp50x
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-GUID: EYYCynxhGlAIOMNbSar8caw0usW2i-c6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX2WcEMygZn1gG
 a1tr8gLLRWi83r5rNnbBBJ6r5tU14pBExC3IbaWGvhl6l0rIoA0DZI6u08eGpX+l6olTrFViRw/
 QoNM2ec+hUKtkmiUDjROWAEcXEsfdkc=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fb61c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=F3v9Kh8TxewD1bH5_NUA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: EYYCynxhGlAIOMNbSar8caw0usW2i-c6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX1WACp4pyIbT8
 x0nwH4aOW+jSIAqGALQ1H4wWhjucG09ityV6xpZujbiX5vvcrdzREQ3ybGRGrzt3H/kUhxtdmZt
 aewMhTBlLbec9KmdOemCHKt1uSdRwiaSOOumBbTu3KjOhutShK+ZoPrGNEtkLAGYN97I8JoiCp6
 qiLovHRPtA6nJtHKJH6+lpXRQyEL3WDukpDmMVjJo6UBlC+ChN0cHAErHBYF3Mlc9WZ7BY2txko
 27sLu9a9C1oLIFMWujF2hAPEVnIatfomVxc5NzM7nY6JW5FrbxdXFnk1//fofSrRx4iL7lFICG3
 nmXr/kAJzcA+rk39WtpdUfDlYVbQcDxJW2g+/xaGWCphqYSnzKw+LKiERcFFTGARrmn7zHv5YTy
 gPxC84NMjptaGJVoO4O40jUjhO/ON2vNS8NYgs0ds6hRIjwx06ql8Bb9Cr/eS26fWTRp8cps5wg
 kFqblt301EIVcqNs4tw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220933_534655_2FEF5482 
X-CRM114-Status: GOOD (  12.66  )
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

Once ath10k reaches ATH10K_STATE_WEDGED, the device can no
longer recover and remains unusable until the driver is
reloaded or the system is rebooted.

Userspace daemons may continue issuing scan and connect
requests, which the driver can only reject individually.

Mark the radio as hardware-blocked through rfkill when
entering the WEDGED state so userspace stops retrying
operations against a device that can no longer operate.

Both WEDGED transitions already route through
ath10k_core_enter_wedged(), so adding the call there is
enough to cover them consistently.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index f47727d461e3..c3d1765e852c 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2562,6 +2562,9 @@ static void ath10k_core_enter_wedged(struct ath10k *ar)
 
 	ieee80211_stop_queues(ar->hw);
 	ath10k_core_wake_all_waiters(ar);
+
+	/* Hard-block so userspace stops retrying; cleared on driver reload. */
+	wiphy_rfkill_set_hw_state(ar->hw->wiphy, true);
 }
 
 static void ath10k_core_recovery_check_work(struct work_struct *work)

-- 
2.34.1


