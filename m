Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1BF60A381D
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WNOkBZI8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mj6BlxSs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J9jV+lUL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lP/2/BbklGhV5k7PusUfPKfoaHvPlEeF+4C/tZ+E3Co=; b=WNOkBZI89X4md8
	GgS4JQknvz6iIs2mGix+CFjHxwWybxax6PjbGjgpOoorvdqClREEva3E2TeQp03UzDIQYWuGgdwX4
	F3d0j+Pqg4V0qVPX1Vm7AhGb3qNsKK5D4wvYi8CN8U4W6l0JR1lDY9on7LMnptlYgBp2LZqUHZMr/
	zBO5zB/CP1L3olaKuQ81lP1EJbtAy1bqZkUIrG8EC7AE9r4m6H/BcpLO0/gChomamby1MXegbwR01
	q5txHnlYFwd3L6AlTRySo0Yjvd6u8aFoIck+hH7obfqoTRh4FCDESdXVhW442r1NZxfMBGnIcyEQk
	ktDuReUqStsNNUQnXkYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdXB-0000000ALyg-0Z7o;
	Wed, 02 Dec 2026 06:09:41 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX9-0000000ALvW-16Qd
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 06:09:40 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22txRq2665454
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 06:09:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lP/2/BbklGhV5k7PusUfPKfoaHvPlEeF+4C/tZ+E3Co=; b=mj6BlxSsdXTB9J4u
	Jmxk+VDOSOGNu7mw6YbjjIRTePujyA215dXvFWlJw0buUv6SnUqTKR8Jr3C44pvv
	kPQLBL75ydpn6JV8tQF6hkNoIB8IcA1uNjBk16etj27zkiPCjKJmzn/Za8XKm+u0
	tGS52ykBq88iJ3WSEUgDBD7QNMHnVgBWPhSc+PuvP1zgzqRtsHfUSQAKETPqoh2l
	uqNEwfodYP4olP86nTFlLDMgttGLO6orI45TmfqNuS/6paWbEzsO4lQqNzR7IxMV
	7JvUh8syzw0clg3ACfCMWsZSMl9lWJHePIBXbM9ZMod//cOD27oXS1i/gHmv2ZkS
	GSE7Ng==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m921wt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 06:09:38 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so14201564eec.1
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 22:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191778; x=1796796578; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lP/2/BbklGhV5k7PusUfPKfoaHvPlEeF+4C/tZ+E3Co=;
        b=J9jV+lULny8IWztuSqBn4+8Z1GCdcx8JOF1HF9HzGOimxoWaRRp6OOOEIuKk7J1q/S
         T2dMPMkeZNSYsJeFWZbMPyinEcHjXHfycEXSk9wKcYWjZocTQy3mYOLHlvYYH1E1jiEr
         /KrCdVkNgkznyVJP9Wc8Z91Qc7p7bu/SoRVHNLMdw+q+vx3FAPovf7Ne+0AjXKfBMhq/
         4P9O31jViApowmn/yUlQVZtWAPOtgSHjuJiyF/L0VkTAPGZRUEzMtISUpIGX/M9cmkgJ
         UOfTavlgNt3MFNwu8cvz8sBvFjpZRbOsf+nSOZV4UTUwfU7l/fr8Dwb71aabUsanWMIO
         9Ehg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191778; x=1796796578;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lP/2/BbklGhV5k7PusUfPKfoaHvPlEeF+4C/tZ+E3Co=;
        b=G1nrRXqV3AP/VN5bQieTf7Nz9kFzt+HGV7Pz1CQmKZupiO7XEynxcil0Uq1d7uNBOO
         zlpx+SzM9oiHSNg7Sousc96Hqg1FfTlfCVVD/idrSlohu2NMTx3usClVfa2FEQJ4mSIc
         PsoS+jqLQztp8MgHSRx0ac9SFR80GbXF80R78RALBC2xeDzeHfkkiJgJbMm/oWoBukZY
         AiWr2w1V85eYIYKDudiYHNX2gibWXwVTC+2kVjFxiRSrcdt3kjA2RHmvJOenU5YgItkN
         ZfDwXqJ+c2/xGLj4oh4OfRUrrGT+wAqeYZDyuCdO/iiCgDGCuc9lwkqnXFdnnQzL3e30
         TpLg==
X-Forwarded-Encrypted: i=1; AL+hErHS6XgcOAhuCu+9hC1uJZ/FdNmTRRINivX4r7fOFn8l/UKSOMEPTqsyxx980yjgqpLjVsQ0qx8=@lists.infradead.org
X-Gm-Message-State: APuU4Z8TeWtI3DbsmMXzqhYsR8uYbnEld0lZOJH/bWbxNarSQT2CnPxe
	p4bVSXOwdSlxsk0WkD4+B8MDiPj/H7O/VckFh0w7lBWjW/x4LJz9MxlctHKb7GXe3H8gdbNvL0P
	t/7tJDks7cM/8fW0jnrq+1vc8MDhtElzuMLbERqqn8OpALd/vXbkruVAUaj1EV0RP
X-Gm-Gg: AZFdTZf/Oa9n9ccnihlxgTdzwfA+YLGw7qxjrvdRhrWhFUcQmYfQ+MF4Rje2/K3vzG+
	SWfVKxcBr8I0BJlpIG1093IjLRDp//QrQdbWvExZ4JQmBiZivQRJlkOcRvZCgOgH5UMI9k3tOJN
	qr+ZX4fvmMePO+JNKGG+YPFAjRisIH72QXNi7FdOuzNNTGjspWG2Z9D3MULK5AvBDyWmKGSBXc/
	vWG5gnHYrGOM9/i+hmDkOW5YisyOpj2QcQwtUxllsmAXwVJz8ZFaUaNe82iI1ikoVQ2B9OXHkGm
	znnPEvqj+coLStyOBjgRk0agdJKmvP2hUKL5m5sDLUv8mniYyDbm2wupiDahfSt+VZmD0Ogkqhj
	dwwj1bHIV8lMVQzGyno5V30PwKNTwGO8P7CIAghauV+ZpDkM2ei4FmCMPQtlxI2GSN6bE6Rnkg0
	VDwyueuxJ5Zb+5VXtECUmQFPEn
X-Received: by 2002:a05:7301:4281:b0:386:a193:9afa with SMTP id 5a478bee46e88-386a1939c38mr35797414eec.11.1796191777917;
        Tue, 01 Dec 2026 22:09:37 -0800 (PST)
X-Received: by 2002:a05:7301:4281:b0:386:a193:9afa with SMTP id 5a478bee46e88-386a1939c38mr35797389eec.11.1796191777353;
        Tue, 01 Dec 2026 22:09:37 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:36 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:21 -0800
Subject: [PATCH ath-next v5 12/12] wifi: ath10k: drop async writes and
 sleep timer across power cycles
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-12-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=6391;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=NLXfSxoR/lycG+D9rsZAD1G3wiC4dHa53PP7DoYDZFQ=;
 b=VKfTmKWEhbWyImQbGC0NKzAhjZqTkSDAjlIPoOKtU9pRlDLow49jIO125cdjvsgiOX0BcM5Qs
 n9Vl7+7ZOCRCPZLIuPexFXQgwVFlk+n6HknHOSBpV1GIx4t82doEQjS
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX+ALkC4pyqZh9
 smaSTt/ReWAKdUQBfJwrRiZ/IeRGfdI9qHe6SO6aKSDrnEo+eFz+WqXutQo/KVkNcq85yE3pLlk
 n1RyXKML3Zpm1YMN/I7olxPO4noxEhZVWG4XGx2ME0lpcFV9TcUmOOjhVJqyOPKjs4s5Q1vW4Rp
 iGO9OUqjXzUpwM2iqnrjTQdSAIZK+SL4aXrtxYJy73PyYAKZeNglIf4vgooSm2tB+tK6bIjhr6Q
 4E5ulU9g6eMOv7tQcxd12YuQCkoxoilkcp5awsgKQki3cHcLHKq9pj4a+MtZY2/hQrbo2e8xJzs
 qlChFrwhOspGCOlnRG/42tbOwvRszLhvyKURaihk0jr1lrFduu/3ZAagonvruxePKFKCsQqfcWm
 ZISt1pFLUXkrCutp9C/MYXysxk3vR8lJbPOuzWuf608xldBOLLoB97EZiMov43LCSADLE5yzIsx
 W+0tqyQxHQfOuTs5Vfw==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fb622 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=EIyJAcm3C6sHiRGhpT4A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX58jc+JHA9oDp
 6kveSnvtSizFuVjI35Nv22XUjTGNf7nJ6mnXLYXAx/3xfblWMCvpWVVExROvHfvkcw0plKXp0tB
 hMIxgxOC/cSrWJO3mZlMve9fMUfNjmA=
X-Proofpoint-ORIG-GUID: Z2fA29ZjuCu14S-7hvlW_jb6kYSstJCd
X-Proofpoint-GUID: Z2fA29ZjuCu14S-7hvlW_jb6kYSstJCd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220939_324949_665B9DA1 
X-CRM114-Status: GOOD (  21.92  )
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

ath10k_sdio_hif_tx_sg() queues writes on ar_sdio->wr_asyncq and
schedules wr_async_work. The SDIO sleep timer also schedules this
work, and the work may re-arm the timer.

The current shutdown sequence does not prevent this activity from
surviving an SDIO power cycle:

  - ath10k_sdio_hif_stop() drains wr_asyncq once, but new writes may
    still be queued before the card is marked disabled.

  - ath10k_sdio_hif_power_down() deletes the sleep timer but does not
    cancel wr_async_work.

  - ath10k_sdio_hif_power_up() does not clear work or requests left
    from the previous power cycle.

As a result, stale work may access the SDIO bus while the device is
being reinitialized in BMI mode, causing errors such as:

      failed to read from address 0x868: -110
      failed to read fifo/chip control register: -110
      bmi communication timeout
      could not write board data (-110)

Mark the card disabled before power-down begins so new asynchronous
transfers are rejected. Make wr_async_work drop requests that raced
with the state change instead of accessing the bus.

Synchronize the sleep timer and wr_async_work, then drain wr_asyncq
during both power-down and power-up so no request from an earlier
power cycle can run during BMI initialization. Factor the queue
cleanup into a helper shared with ath10k_sdio_hif_stop().

A dropped request is completed the same way as a written one, only
without the bus access. HTC messages go through
ath10k_htc_notify_tx_completion(), which lets the endpoint release the
skb. The IRQ disable request signals its completion and leaves the skb
to the waiter, which frees it. Every bus request is returned to the
free pool, so nothing is leaked.

As a result, ath10k_sdio_hif_stop() no longer frees the skb of a
non-HTC request itself. The IRQ disable request is the only such
request, and its skb is owned by its waiter.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/sdio.c | 68 +++++++++++++++++++++++-----------
 1 file changed, 46 insertions(+), 22 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/sdio.c b/drivers/net/wireless/ath/ath10k/sdio.c
index 2503af73ad67..f574333c1be3 100644
--- a/drivers/net/wireless/ath/ath10k/sdio.c
+++ b/drivers/net/wireless/ath/ath10k/sdio.c
@@ -1459,6 +1459,31 @@ static void ath10k_sdio_sleep_timer_handler(struct timer_list *t)
 	queue_work(ar_sdio->workqueue, &ar_sdio->wr_async_work);
 }
 
+/* Drop queued wr_asyncq requests; caller must ensure wr_async_work is idle. */
+static void ath10k_sdio_drop_wr_async_reqs(struct ath10k *ar)
+{
+	struct ath10k_sdio *ar_sdio = ath10k_sdio_priv(ar);
+	struct ath10k_sdio_bus_request *req, *tmp_req;
+
+	spin_lock_bh(&ar_sdio->wr_async_lock);
+
+	list_for_each_entry_safe(req, tmp_req, &ar_sdio->wr_asyncq, list) {
+		struct ath10k_htc_ep *ep;
+
+		list_del(&req->list);
+
+		if (req->htc_msg) {
+			ep = &ar->htc.endpoint[req->eid];
+			ath10k_htc_notify_tx_completion(ep, req->skb);
+		} else if (req->comp) {
+			complete(req->comp);
+		}
+		ath10k_sdio_free_bus_req(ar, req);
+	}
+
+	spin_unlock_bh(&ar_sdio->wr_async_lock);
+}
+
 static void ath10k_sdio_write_async_work(struct work_struct *work)
 {
 	struct ath10k_sdio *ar_sdio = container_of(work, struct ath10k_sdio,
@@ -1467,6 +1492,12 @@ static void ath10k_sdio_write_async_work(struct work_struct *work)
 	struct ath10k_sdio_bus_request *req, *tmp_req;
 	struct ath10k_mbox_info *mbox_info = &ar_sdio->mbox_info;
 
+	/* Card is powered down; drop requests instead of touching the bus. */
+	if (ar_sdio->is_disabled) {
+		ath10k_sdio_drop_wr_async_reqs(ar);
+		return;
+	}
+
 	spin_lock_bh(&ar_sdio->wr_async_lock);
 
 	list_for_each_entry_safe(req, tmp_req, &ar_sdio->wr_asyncq, list) {
@@ -1584,6 +1615,11 @@ static int ath10k_sdio_hif_power_up(struct ath10k *ar,
 	if (!ar_sdio->is_disabled)
 		return 0;
 
+	/* Flush leftover sleep timer and async work from the last cycle. */
+	timer_delete_sync(&ar_sdio->sleep_timer);
+	cancel_work_sync(&ar_sdio->wr_async_work);
+	ath10k_sdio_drop_wr_async_reqs(ar);
+
 	ath10k_dbg(ar, ATH10K_DBG_BOOT, "sdio power on\n");
 
 	ret = ath10k_sdio_config(ar);
@@ -1627,7 +1663,13 @@ static void ath10k_sdio_hif_power_down(struct ath10k *ar)
 
 	ath10k_dbg(ar, ATH10K_DBG_BOOT, "sdio power off\n");
 
+	/* Reject new async writes and drop already-queued ones. */
+	ar_sdio->is_disabled = true;
+
 	timer_delete_sync(&ar_sdio->sleep_timer);
+	cancel_work_sync(&ar_sdio->wr_async_work);
+	ath10k_sdio_drop_wr_async_reqs(ar);
+
 	ath10k_sdio_set_mbox_sleep(ar, true);
 
 	/* Disable the card */
@@ -1645,8 +1687,6 @@ static void ath10k_sdio_hif_power_down(struct ath10k *ar)
 		ath10k_warn(ar, "unable to reset sdio: %d\n", ret);
 
 	sdio_release_host(ar_sdio->func);
-
-	ar_sdio->is_disabled = true;
 }
 
 static int ath10k_sdio_hif_tx_sg(struct ath10k *ar, u8 pipe_id,
@@ -1657,6 +1697,9 @@ static int ath10k_sdio_hif_tx_sg(struct ath10k *ar, u8 pipe_id,
 	struct sk_buff *skb;
 	int ret, i;
 
+	if (ar_sdio->is_disabled)
+		return -ESHUTDOWN;
+
 	eid = pipe_id_to_eid(pipe_id);
 
 	for (i = 0; i < n_items; i++) {
@@ -1971,7 +2014,6 @@ static void ath10k_sdio_irq_disable(struct ath10k *ar)
 
 static void ath10k_sdio_hif_stop(struct ath10k *ar)
 {
-	struct ath10k_sdio_bus_request *req, *tmp_req;
 	struct ath10k_sdio *ar_sdio = ath10k_sdio_priv(ar);
 	struct sk_buff *skb;
 
@@ -1983,25 +2025,7 @@ static void ath10k_sdio_hif_stop(struct ath10k *ar)
 		dev_kfree_skb_any(skb);
 
 	cancel_work_sync(&ar_sdio->wr_async_work);
-
-	spin_lock_bh(&ar_sdio->wr_async_lock);
-
-	/* Free all bus requests that have not been handled */
-	list_for_each_entry_safe(req, tmp_req, &ar_sdio->wr_asyncq, list) {
-		struct ath10k_htc_ep *ep;
-
-		list_del(&req->list);
-
-		if (req->htc_msg) {
-			ep = &ar->htc.endpoint[req->eid];
-			ath10k_htc_notify_tx_completion(ep, req->skb);
-		} else if (req->skb) {
-			kfree_skb(req->skb);
-		}
-		ath10k_sdio_free_bus_req(ar, req);
-	}
-
-	spin_unlock_bh(&ar_sdio->wr_async_lock);
+	ath10k_sdio_drop_wr_async_reqs(ar);
 
 	ath10k_core_napi_sync_disable(ar);
 }

-- 
2.34.1


