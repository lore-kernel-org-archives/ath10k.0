Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B2960A2614
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J9Qwb491;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXOKyRXR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNE6KUN2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sxCotk0PM8f1tUsk//GXPEbHi0pw4OhfPwle1MsS/oA=; b=J9Qwb4919QDrUF
	R/9Mm664IgQPPtdWkFPD10Jogk0S9ZAgt/tbAbi89cey+J4pkmUVhrEtEpTxEOLWcI79RSWTOYSoP
	QXc5bEZGgdhRB7K7NeWiUsBj737v4UncW0Tnj9iK3uvrq8DomZYKy/J4AeQnYkkloElFpJrnWbFz5
	aPG+z1uiqAHAD8Www/fOeKSAJwpna+A369EtoJNPM7UNtkNTxX0YYYP62hNf5DZ45hzhQSeTpb3x8
	7+fi94thlt8967st5ROneVXFNHY9PrK2NL4HXb3CQZdRyk+Hfya/P7c/5PF8bGiY/SLEIBP43M6kS
	31Ehodi5QaO7SUChxK4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX8-0000000ALtj-1tZ3;
	Wed, 02 Dec 2026 06:09:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX5-0000000ALox-1wk1
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 06:09:36 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uHpT3158820
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 06:09:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sxCotk0PM8f1tUsk//GXPEbHi0pw4OhfPwle1MsS/oA=; b=CXOKyRXRcuKOZfFs
	Z5fJRrg8hL02SkRVQe/1alZZ2gOvXA6Bl2SdbrfNk1j2ZSaDr8oZ/aHKoMkTchxm
	gzwgDx8+CMgbRxEVHkpcdXlybIR9YoYPRNDFakkoGVyJ1bsE1xndNK0O0uv7I9sO
	+963Eg33PJMmoAJZE/U2Aj1FBlolRzY2OQHEVnzj++1fNW3rlAFnlT6wi6RvxD8E
	fEpFQUdId8bGa2pCO7TgUOZCXd1xt7NlXN9owaGhZNH5hnhAAvm/KR3VBn7iSL40
	8ZGDfC4orgM1eS/De/QsC8gTNIAKjHXT7B9VdbdSpDlVP1skzIMmyEvzbc2J8I8D
	2+X9ww==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1a1pa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 06:09:34 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386b8624cf7so659567eec.1
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 22:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191774; x=1796796574; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sxCotk0PM8f1tUsk//GXPEbHi0pw4OhfPwle1MsS/oA=;
        b=BNE6KUN27AQK4nz0MxcrZrzgKkpj3jwHbwdmUwXswCgT3+aumbIVOIyxgoKxmJskPE
         XrkHqtP2LP2ZnlEdux0PM4idmtJJk0nbTQoVCqAGOeQg1So+k1Rl0tXmqixvFlp4Qedb
         a6cJHC/1WqIU1x7VdmewnWwZWyK043qb4VJTjZcBnqDDM3rxiwH3vRipryIQRaJeP9Ja
         BHDd0rNTZRWEqzh7jd9egFQUeqL6R/SMEc5zCMzEVTjLEHCH2l95agS/1AiHs8E7nSiQ
         yCEs1/blWLWvt2RRO6fXsHR37xF5Bx0TVuBsIoV6NmdBUmUM7nS4jc136mkJwz58O3aB
         A6xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191774; x=1796796574;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sxCotk0PM8f1tUsk//GXPEbHi0pw4OhfPwle1MsS/oA=;
        b=pOSAX7A8mTboaDjbr15wpn0dA3y3xsQfPJf23DfP5IDvqN9MV7wWnPU23ri2Sz5wsQ
         Jivl2y6+pWbkR1Hk9okPpkHP2v9ZI7e8Ps9ycwAuFBS9gqZcUw9DZ5d7/J8/hY1Jj43r
         d062X4iw/f0dXqz4/jkARAPX5/hLFNphC/Pob6NtKzPdtZQQOwpwiOXaqQ678NI7RHl4
         dn+/yEOAOoeQhoxGIcTg6Rv9WnkvjSbwzwfp/creY6lWqp9HxA8yeIBLzx/9jPQfzCkG
         /je3hB4s7mpzPVi2meAKSZOtnPUj1WzOO8T2b8euXISmZfShFnifwrVWfgLrT9KhYgaQ
         hRtg==
X-Forwarded-Encrypted: i=1; AL+hErHaC7nZ6aihb88fxQc72XHHrO4RObUieHEU3YA2cEGXesatNgiK0rfT8bMdqz6p5Ii4EqQZj/M=@lists.infradead.org
X-Gm-Message-State: APuU4Z9u10DO7uzALvwHtdwF0MUqgS+KTA9hrUmw0IzVwmoFH0fMYQYF
	SG5aqLH3PXzD0lZgxoRjLD8oRUA2mM8iI//Gc2hO8+JLNbMYvPZMGQUi0AFAsjamyx/h80ypAUf
	Xo3vnBq07kpEQDzL0aY9baQGxT7ndyggfCprwsfhqqRPNZJi6u00yDMY1E7U7giGG
X-Gm-Gg: AZFdTZcpQfADrs+pGvaFSjsRWFPKtZozjq7SqvMR2W4AVhB2HnxzQ99EWmYjjzEp8Ly
	gKhNorbS4RIs0vhbNjfmFFVqN5yA6Ff2uSAh+DWLrF3R8elk3BtFe6XF5Dd6wuvoVlOfMyu2KwY
	ZHL8onGTLS2W/65AyPf0XMEAQbcBTbxckoSIAYx07pEBLbxBbOH8/fFEbonL0iTzVBz1cqnEB3V
	TeMnwfHdx+nOJHov+fPa5icK2o7PAw6mVgfm/nx1WGueESXWeheKCIeBTHg3MlEwE+wyMROktbe
	CeQlv3kr0rKEOQV7YrL1jfqBks517IMHloxg7gzKMJHPzCfasy0oD5Y6sRKBCLoLt/oWlmsS8Ck
	PiTzkl+a8xXe9bkpRYBdyDG1o2uMMmkyKlsukMTF+MOhZQxOfv8nEgVDB1l/mp281QG41KTacJ/
	JHaoDd6ob45j8JxwV2N1fYEa9F
X-Received: by 2002:a05:7301:269e:b0:376:5b99:a816 with SMTP id 5a478bee46e88-3856c2c3fb4mr37739138eec.3.1796191773520;
        Tue, 01 Dec 2026 22:09:33 -0800 (PST)
X-Received: by 2002:a05:7301:269e:b0:376:5b99:a816 with SMTP id 5a478bee46e88-3856c2c3fb4mr37739105eec.3.1796191773005;
        Tue, 01 Dec 2026 22:09:33 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:32 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:17 -0800
Subject: [PATCH ath-next v5 08/12] wifi: ath10k: trigger recovery on PCIe
 MMIO wake-up failures
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-8-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=3340;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=TseQfH67eDZBmg6HhvUBlD9xj/BQ23rYJ9LWaQWoSWE=;
 b=jhruwqnSMFJYwzeNQBCvwa2YPzofDyg0/Koc+Vtnll7JGhvzCpXe62hHEU/styf+Cu/RtudPm
 kbjHdXEqTsTA3ESh1d7GtnyCZ2xh8grT1vtEzseBA8928cpCAVmt+rA
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-GUID: Un8J0unRb9gihs4a80IA-oe2jl4TiXBC
X-Proofpoint-ORIG-GUID: Un8J0unRb9gihs4a80IA-oe2jl4TiXBC
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fb61e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=r31ynADB2PxU4kuVuc4A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX/05tkXWUvKvA
 k2DGcO7rNb2S6FVFwClZu9LlR6Zjt+wk67j8Dk8XgsjBSf+VWbGHeSKr/T5t7U2ab+c36kJkGeC
 ZZO4ZSZfRd93jDbg60cyWX61xFDfUe3RS5BWzUXHGmg4KVBrX+/Mdv5mhegzfW2ZSOhYw9qLtij
 Klp2Xrjow/Ey+CuJKDl8rwVYHAmG5fW946v6iEBz1+UBeZMbnBF7ZrqCc/dQdmnVfZ1Z3YhLQ9p
 on+ftkrORJOynenykTQ2nKGQY0nOaSuAiGpvbXKXC8BBel9/Rav8H6pnf7I8UTHHJnKyU+cfJDi
 idl3+RRufXUeDfieWjA+9D5LzcFgnpwsPC8e6N1+hA9NWLxb+IeMXLwCAKG8qgFoiGgRDdovAku
 0GamGj4WZbD/7oOW6X/prWWyJ6n9FfNYNsURTYoT6YHD1rx8JtzOJVEBXuxCNAGXrB7c5iIaFk6
 tFGOlLK3Yh0/4pqmuVQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX+WLYoDFIACXE
 4Bxn31OPt20acnKMxdhDeI0WfeK6V7bIxjWkmh6r3EdxoiDibvysZ6SAUr3CLvXX7tfxdBpPKRv
 k0YDh7y8FJW0iaXmUHFGnR/cdCY4T8o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220935_624741_B9665170 
X-CRM114-Status: GOOD (  17.02  )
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

Commit 77258d409ce4 ("ath10k: enable pci soc powersaving")
introduced MMIO wake-up handling through ath10k_pci_wake().

The current code only logs an error when the target cannot be
woken for an MMIO access:

  failed to wake target for read32 at 0x00036044: -110
  failed to wake target for write32 of 0xfffff81f at 0x00034834: -110

When the target or PCIe link stops responding, an MMIO wake-up
failure may be the earliest indication that the device is no
longer accessible. Since it does not trigger recovery, recovery
may be delayed until another path requests it.

Trigger recovery immediately on MMIO wake-up failures while the
device is running. Also abort PCIe wake, BMI and target-
initialization waits once the device enters ATH10K_STATE_WEDGED,
because no further hardware progress is possible.

This triggers recovery earlier and avoids unnecessary timeout
delays that may lead to suspend watchdog timeouts.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Fixes: 77258d409ce4 ("ath10k: enable pci soc powersaving")
Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/pci.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/pci.c b/drivers/net/wireless/ath/ath10k/pci.c
index 335bc7c488e4..0bb80452d17c 100644
--- a/drivers/net/wireless/ath/ath10k/pci.c
+++ b/drivers/net/wireless/ath/ath10k/pci.c
@@ -478,6 +478,10 @@ static int ath10k_pci_wake_wait(struct ath10k *ar)
 			return 0;
 		}
 
+		/* The device cannot wake once it is wedged. */
+		if (ar->state == ATH10K_STATE_WEDGED)
+			return -ESHUTDOWN;
+
 		udelay(curr_delay);
 		tot_delay += curr_delay;
 
@@ -642,6 +646,13 @@ static void ath10k_bus_pci_write32(struct ath10k *ar, u32 offset, u32 value)
 	if (ret) {
 		ath10k_warn(ar, "failed to wake target for write32 of 0x%08x at 0x%08x: %d\n",
 			    value, offset, ret);
+		/*
+		 * The device is unresponsive and the write is silently
+		 * dropped; recover now instead of waiting for a WMI timeout.
+		 */
+		if (test_bit(ATH10K_FLAG_CORE_REGISTERED, &ar->dev_flags) &&
+		    ar->state == ATH10K_STATE_ON)
+			ath10k_core_start_recovery(ar);
 		return;
 	}
 
@@ -665,6 +676,9 @@ static u32 ath10k_bus_pci_read32(struct ath10k *ar, u32 offset)
 	if (ret) {
 		ath10k_warn(ar, "failed to wake target for read32 at 0x%08x: %d\n",
 			    offset, ret);
+		if (test_bit(ATH10K_FLAG_CORE_REGISTERED, &ar->dev_flags) &&
+		    ar->state == ATH10K_STATE_ON)
+			ath10k_core_start_recovery(ar);
 		return 0xffffffff;
 	}
 
@@ -2248,6 +2262,12 @@ static int ath10k_pci_bmi_wait(struct ath10k *ar,
 			goto out;
 		}
 
+		/* Stop waiting once the device is wedged. */
+		if (ar->state == ATH10K_STATE_WEDGED) {
+			ret = -ESHUTDOWN;
+			goto out;
+		}
+
 		schedule();
 	}
 
@@ -3308,6 +3328,10 @@ int ath10k_pci_wait_for_target_init(struct ath10k *ar)
 		if (val & FW_IND_INITIALIZED)
 			break;
 
+		/* Stop waiting once the device is wedged. */
+		if (ar->state == ATH10K_STATE_WEDGED)
+			break;
+
 		if (ar_pci->oper_irq_mode == ATH10K_PCI_IRQ_INTX)
 			/* Fix potential race by repeating CORE_BASE writes */
 			ath10k_pci_enable_intx_irq(ar);

-- 
2.34.1


