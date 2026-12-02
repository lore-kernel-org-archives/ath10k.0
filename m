Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C212606A6BC
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T1T31oTH;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hg5ZKXjP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=etPfHU5f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Vser1H4uoyCI790jBjAdJ4/BRmWeM7bejwZu+k7L9dw=; b=T1T31oTHcEwpdN
	OMPuEqCp7ws1zMUgbbKtPp76b39/KaDQo75sT/e7A/HjVlLc8Ogbjj5xDngKu7Qb2RlkaZem3hbKw
	v2dqNXKBlXYlUF1eGoncZml5dDmt3NQ47BXITZ53ZulQeNlvV0LFSmhcNOs9CoaYNeso2Z6UTvDHI
	kHOToIZ0AV4XyCQRnENy3XLmyZojGTB/BE+CljkBo/KKl6e9prCleOdKrGV6OdVPRTn1rczh34YOE
	UGCK42TLOPuKYGu9TxEeOpT/VsnmHjTKeYvOyMKr1gRELA1eTLllD0zI4OmQpZ6+Z7G4io6/o5RQJ
	/pSgQyoDTiaLnBEtrmHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdXB-0000000ALyS-019V;
	Wed, 02 Dec 2026 06:09:41 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX8-0000000ALsm-0FeD
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 06:09:39 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u4m83583881
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 06:09:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Vser1H4uoyCI790jBjAdJ4/BRmWeM7bejwZu+k7L9dw=; b=hg5ZKXjPdRMzQzV3
	53BKBivJZQXokhbiduSpi+tb/J9cDwNzgNmtXwY0l42BKNvizznyKn++i3pSvuMv
	v5pQxe7oozkrc6ECgwxdhAvFkh5ss9Gtno70z3KyRogsmMCpXd+SRPAagX08V7Ec
	RUP4KCsjx1UNq4a29hhKZTihQNrdXeWBa1KYEuqNVU5MGtaWWn99IbaL19ne7kh2
	/OktGs1zpzGbVm94d4Cvsh4ehbVopFw5Z7T93kZ1lYsy4wRV9vMl8E4Nx9tj+d2C
	c9bTWIkEZB2LQgLHnH3XnM2JMerDi1F6n+6iszexedMX6t0cdOzN1uLvbv1jzEf2
	s6YDnw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vjrp1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 06:09:37 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so15505642eec.0
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 22:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191777; x=1796796577; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vser1H4uoyCI790jBjAdJ4/BRmWeM7bejwZu+k7L9dw=;
        b=etPfHU5fdLMLGOzvYcJU1OCjPJxPJbBHhnYt58wScAlgabDZQop+8xM4u0DN2XjoTX
         1oZFkAh9+0A4lx4bAxyExq6/nlwWYb7AMMM5M+CJtKXMyxq4wuUUCocnOSJ1VeLy6SXI
         lBE6JWq0E8Ah+Rv2g/9yYmi6zyH6fl2YEDr5/s2um+NcMjJWjJmrtit+jghzFk9/5u02
         uiEQw8w/ypG9FVd1eC5k1J/moRck+e+5qu1QEfqpblMs5JjoJ7ll6rR1yTvsE75rClVc
         BaanaKTI2KdRKoOVSFZ6bIor4NRaicJi3Ce0lHA9hUWwdKLb2KgfXsfdGgUKFxBeBtve
         dnsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191777; x=1796796577;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vser1H4uoyCI790jBjAdJ4/BRmWeM7bejwZu+k7L9dw=;
        b=SiQpPu34iZOVqbm577hOpekvESmyLVYJE5s7dnGb4aE+4LExkQzm4BYVpTNlzaXGSq
         3IafBdvyszzFBN+ZvrIcwrL+7BBS2AxcaW/50OsopA24YOo4TCO3Sy73sy40SwVhqWA2
         pJBRxd2sElshVvaHi0reP8BV8BRCXWoTCgIr9DMuVRFK5On8M/raXpsw3c8Ql0pq/+RY
         8aCni1qH20FxELkqCw60MZzMci5UdcoC1J1VSpq5SGeRek3uiCV3oKJ+IszRTJdSty62
         +FJkgIr/mVN9J5IUo5ksulSkh1t3sbXG/hRyKsceMTraE/ccRAs74GVWr31Ff5T66oHH
         UkXg==
X-Forwarded-Encrypted: i=1; AL+hErHUrna8xsS5Hu3p6rQDf5tdeoIiWW3Fspgiok/EhB0C0ewA2tWfkuTsx8+b7YFFkrAGYKLZ+6o=@lists.infradead.org
X-Gm-Message-State: APuU4Z/rdaBLTTH/ammk/Z6vMGXYhvvSkXm8DnHV3Jat2WACn+1GlGd0
	CUIC3dRRVT4iZnRXRY3i+IZurYo7nU9dnGk+3gKG27Bw8jR4pNj6F7jQQF9YrKlkYi5yRnyk5hh
	A7ZrNjDuSnfqNhdGdasEcUd6LJ/zcc6CX8C2Zbx+aVDinFWov9hY3wxm0Duuwv5znt/A281VQDs
	4=
X-Gm-Gg: AZFdTZeZBPA5oamVQDC2KqFVGjLqfN/ktS8ymMJdbPIljeCbTXTN8VCjBoyaMs5+esO
	pu5xNH0Yy9qhhntPtilzn7x4bhaP1fDV7twDAF7o2VYk9t1WXzCkVmflLu/nDnPWbd2JZ4kuByb
	BTYmZUYLOqJNQydqEzpG+nwyviu95zLQgUbrqnkgZUVtAz70mDFVuixFI37hsEdG/aupdSRj6Ft
	V7C8VA7a/2yZNBpkSYGND8StByZRMJDN2pdJrue1jzIAnlIjafddisP6HTjkm7xObP9Cz3vSwd3
	jqvBqM7bq6daxhYs44L+E0ztTJCl6TK9p7WJjWAE2V5FiMTDUweTCVuzs8bNgXJgjD0K+g26ujP
	YZLPUWUO21nqkzoQCPVkpKIzX/MzIr+iknGY/QeiuMnDvG79stbKUFRuT71r6439EOrKO7XGrrt
	XSaPL/CZ4vXxjnxfpS+cIsgg4X
X-Received: by 2002:a05:7301:3f0a:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-3857180d3b2mr59870290eec.38.1796191776803;
        Tue, 01 Dec 2026 22:09:36 -0800 (PST)
X-Received: by 2002:a05:7301:3f0a:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-3857180d3b2mr59870257eec.38.1796191776271;
        Tue, 01 Dec 2026 22:09:36 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:35 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:20 -0800
Subject: [PATCH ath-next v5 11/12] wifi: ath10k: move sdio irqs_disabled
 completion off the stack
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-11-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=3255;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=z/2kaAK6Ptcw74PKdNABRTtro3YHRx3Eo8KYvbVUACQ=;
 b=ByQWWQ63v4KYEzWHFbpmVmChRUSDENNq4+kCkYYlIYA9qFdlNeYU/EV4rSUX0yWvGiF2hsnG/
 t/OLw4NNrCQCWZ3HPX4lFPwuJI6YGnZGW1VkLoCHASnSLKFIgJM467G
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX/4+a0In6o2cl
 dGDmurwLgiHD8GTh0DZz0y+HwnpFrjoRWjS1CX9+vn2TE0D9RG8+20v25vVKNjNG7ZK1ilODD+5
 WiBUbQBTEiMwMBNAuLSVwNQlZ18Jfl/XbcWt7jcNXYbRVkocwiZHwa8pI4n9LHvxK/G0MEDT2Uk
 bnBNmieXB9gp8K8RV2bLovo+v1r9yVyDB+ShjkJ7S8uFrXibISMsvHvA9qjK7yf9i/CBCzfytkY
 XFy+5EOHnHkxQnb7O1FsRJHiEmz/vua8AFpmVGXHsmdTXiv4lNOC6bWaqHaDL5wFZXJ1DkzumDw
 x6xM8EWTgwtKVOpMsAbkSK7naZ3d/ZgmI/iQPLyhO166AnYfNC0mvIgstcLGQaRIr3iwTTPX9te
 og5hBmcv67hG0BejedHqIiU5TNE+iIPLx8BUGRL3uA4IxL4GazDwDUQY/22wD1MTDIDW0fIPm0X
 5Hy3XjphEWd821sn6YQ==
X-Proofpoint-ORIG-GUID: 4Nw2d7mLRdUAS57PKUHsd4l4u0dxpzQA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX0D1ZC61KBbbq
 l6RKliZWrbvZyWD5omIKp7wcD5DdSOg02GR8f8qaqk1A6z7Uz6EUskNnZOT3reJtZmzrwDxHyDM
 WqLEZ+R52tm3FkdniO8z0rs5llt+PeM=
X-Proofpoint-GUID: 4Nw2d7mLRdUAS57PKUHsd4l4u0dxpzQA
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fb621 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=W37Kcoos9alCKp7sCgoA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220938_129317_F9852FFB 
X-CRM114-Status: GOOD (  17.56  )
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

ath10k_sdio_irq_disable() puts irqs_disabled_comp on its own stack and
hands its address to ath10k_sdio_prep_async_req(), which stores it in
bus_req->comp. If wait_for_completion_timeout() expires while the
request is still queued, ath10k_sdio_irq_disable() returns and that
stack frame dies. A later complete(req->comp) from
ath10k_sdio_write_async_work() then writes through a dangling pointer.

Move irqs_disabled_comp into struct ath10k_sdio so it outlives any
queued request, init it once at probe, and reinit it on every
disable.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Fixes: d96db25d2025 ("ath10k: add initial SDIO support")
Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/sdio.c | 12 +++++++-----
 drivers/net/wireless/ath/ath10k/sdio.h |  1 +
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/sdio.c b/drivers/net/wireless/ath/ath10k/sdio.c
index bb2bb885b9da..2503af73ad67 100644
--- a/drivers/net/wireless/ath/ath10k/sdio.c
+++ b/drivers/net/wireless/ath/ath10k/sdio.c
@@ -1925,7 +1925,6 @@ static void ath10k_sdio_irq_disable(struct ath10k *ar)
 	struct ath10k_sdio_irq_data *irq_data = &ar_sdio->irq_data;
 	struct ath10k_sdio_irq_enable_regs *regs = irq_data->irq_en_reg;
 	struct sk_buff *skb;
-	struct completion irqs_disabled_comp;
 	int ret;
 
 	skb = dev_alloc_skb(sizeof(*regs));
@@ -1940,18 +1939,20 @@ static void ath10k_sdio_irq_disable(struct ath10k *ar)
 
 	mutex_unlock(&irq_data->mtx);
 
-	init_completion(&irqs_disabled_comp);
+	reinit_completion(&ar_sdio->irqs_disabled_comp);
 	ret = ath10k_sdio_prep_async_req(ar, MBOX_INT_STATUS_ENABLE_ADDRESS,
-					 skb, &irqs_disabled_comp, false, 0);
+					 skb, &ar_sdio->irqs_disabled_comp,
+					 false, 0);
 	if (ret)
 		goto out;
 
 	queue_work(ar_sdio->workqueue, &ar_sdio->wr_async_work);
 
-	/* Wait for the completion of the IRQ disable request.
+	/*
+	 * Wait for the completion of the IRQ disable request.
 	 * If there is a timeout we will try to disable irq's anyway.
 	 */
-	ret = wait_for_completion_timeout(&irqs_disabled_comp,
+	ret = wait_for_completion_timeout(&ar_sdio->irqs_disabled_comp,
 					  SDIO_IRQ_DISABLE_TIMEOUT_HZ);
 	if (!ret)
 		ath10k_warn(ar, "sdio irq disable request timed out\n");
@@ -2580,6 +2581,7 @@ static int ath10k_sdio_probe(struct sdio_func *func,
 	spin_lock_init(&ar_sdio->lock);
 	spin_lock_init(&ar_sdio->wr_async_lock);
 	mutex_init(&ar_sdio->irq_data.mtx);
+	init_completion(&ar_sdio->irqs_disabled_comp);
 
 	INIT_LIST_HEAD(&ar_sdio->bus_req_freeq);
 	INIT_LIST_HEAD(&ar_sdio->wr_asyncq);
diff --git a/drivers/net/wireless/ath/ath10k/sdio.h b/drivers/net/wireless/ath/ath10k/sdio.h
index b6ac927628b1..e15d941d4db9 100644
--- a/drivers/net/wireless/ath/ath10k/sdio.h
+++ b/drivers/net/wireless/ath/ath10k/sdio.h
@@ -226,6 +226,7 @@ struct ath10k_sdio {
 	struct work_struct async_work_rx;
 	struct timer_list sleep_timer;
 	enum sdio_mbox_state mbox_state;
+	struct completion irqs_disabled_comp;
 };
 
 static inline struct ath10k_sdio *ath10k_sdio_priv(struct ath10k *ar)

-- 
2.34.1


