Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3328C606A683
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L0+DPron;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dOpIlgsl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EL0GrX7r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZS2IEnwVn7wLIIY2/K55aF5RzyXMKN+PFOnOkdjwN9U=; b=L0+DPronmtaRT1
	bRLoI98ouecq1Nx86sag+t0Z/z1NIuHlGQ2gI2zfcGIsi4GXVBeZwSaMB+LQt92BjHRuWReQ2Cr14
	2sV0ystJiFbDem2a/7D4KXRGGLkOjvHwE7ddQwykScBT7KL7mz9NqKJ7xJiGRuFRyOVOnV+lQ7kFv
	6QVWkBu3atyuS/7IsQqUMbgdTrC0QOHSpSNYkwASKaKs4uCc3+NWx4tKQNEq2UAeNKquPJB6LOuzN
	T+QeVniG+/xXgUS0NchrEcd0lBhpxUWFVJjKHOpokj6ixDu6UFrDo9NWj7q36m8VWPyPvzT2XHJQ+
	1A4Zo+FnVhyWLWMdg/uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX1-0000000ALjM-3BiE;
	Wed, 02 Dec 2026 06:09:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdWy-0000000ALgq-2q5j
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 06:09:30 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22txqd2665459
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 06:09:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZS2IEnwVn7wLIIY2/K55aF5RzyXMKN+PFOnOkdjwN9U=; b=dOpIlgslVx6BqS5R
	5En85RxkeE+yqv7NhOJ8yB551DS5jDNiQ/49BTMhI8hfHnLxWXYRWs05VV/q1Bsy
	ukEaaiAoPG7QZKDWuLJML0wy1n3houfYG5SeyOwyXgBxx2N7VoVDylfHg/Hk0tNa
	bbGt9l25AezA5GUPhiClkdzUBH2ctjDBkMX7BxlORiSbxY8g1oQFZAzVON+PaUJB
	OhpF58qfReffESewk0F2wGz3RU27Bq/XqWdzw2Ofyx4i/Uqj48TM1C+Q6G1vr5US
	ZmKJUV3zscn5KFj/Q1nD6nML7Twje29hcFl2JY2aEWwNzXgjxUHZcywe2A1g9on+
	hMYxlg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m921vf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 06:09:28 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-382af5cfc58so5740853eec.0
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 22:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191768; x=1796796568; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZS2IEnwVn7wLIIY2/K55aF5RzyXMKN+PFOnOkdjwN9U=;
        b=EL0GrX7rABCli18Xqbh0eT0NN9ADqNvzhCpNOmSLFWfSBoSHbeCpeMyDxQEE2mcCzp
         gsJkUHK92zSDo5AYyDCmtcOi3rtlfTDupk4QODvY0K/SQSXY3xnIfR6u7ByrnNFzO5d0
         MzQ8ZbR0MCuFpqt6uL27JcxkFcLl3yFf2UQTV6B84IRxRVmKIvZ931zkr+g2Aw8Iy4TZ
         8P2WKC1EMbet3Sphe7S+7EPrYWaspwMZnhxhq0/ujBzQ1FT0R63jLoxlfLhjqcCXfhtB
         0L7dHYrj7yKapibVi9yrIRRty07nRePbfAhUUF5LX4Ipm//cR4ik9Xt3HbOVJkNXw/Y7
         XYYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191768; x=1796796568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZS2IEnwVn7wLIIY2/K55aF5RzyXMKN+PFOnOkdjwN9U=;
        b=D/eyOtj6e7D8wMSWw592+vvROZZzGEfq2PUJa8pspDaWh4qCKiFaVELBMHUq/lpQG0
         PJmh092LrWDvw+WPn18vLSZ/RWbJpeNklbMhLQ+cgGCJc4vPDMkqnswIl9k/tXJJ9m8s
         YUadywUHbIsuaXFXXP/E/a0wlpeVlnaV2wco2tnuyIbomgb9+KENX2e8a8hM3OsaFEyX
         6V1d6LdTUBDJzlFeNOkHIcM3tm0hkv3Aut8Y17i61mP2i17r26qAJc1vNyB8XS/2lgG8
         8CF3PASzjf404vEwMoyVzvJp9DBPfxOpoNpwQGwEsnjZU8dojT/RzyPaCBHPpfWcx9D2
         N+xg==
X-Forwarded-Encrypted: i=1; AL+hErFTSUX66c2FQuEmDQUB+5tPBQ8N1CYBnHTmTvtu0q8dRwyihS2TO3IJuodTJtdRIyYnECTtMII=@lists.infradead.org
X-Gm-Message-State: APuU4Z8lBHRCRHZyQO1iLJJiT6Hvnhul7p7zjxHJMrckaC8TcsUNBPyE
	9NcuaFmTH1SAoxVYTwfYbSS1Z7mVncb4zMl5efB8pOA6M+zt23kHHCKZEC2z223+6mwvyvhTYTc
	L3wR1K4E6U0Y1R+i0perV8SRmmpv9NUYhqovTq63okZmlfzhSmqPdpfaLWUSSBS1A
X-Gm-Gg: AZFdTZexAceSvSnQJzRc6n44lTrsWK4bhg5GIuAMbRZsd7ID+FFDpJr2QnyJybeo4Oc
	6mJYQnIPOjUyJfyAbPL4yXplPHa7ZCCndXlCO5ra5UuOXlbZcUdU1SzuPj3oIP9BUc8f27wrk1D
	Yq8UjU2e9b9wM1tiklz7JFplG3ffaLqHPtenzjxZ9mLiR30zOxkb2/BJG9JPaMI1bJnv6dNFZ42
	PTyIebjpFe1TkqOYfMIdRL4wmbdGUq3wif9hsA2CVg11ssf7YlUIhZxJNqzfEuKzygCFwYJ9hZt
	stnn4e8cW9CSqVGGHsjZKYAXwqppIAzfWjhJe80JXb2eLpKqQfYgycFctwWyNrvpw5fP3qAQTa4
	7uzFntTf6IwzNveTSt/LcO1xCI3kuunbFUnZBZyjEvnM4zEIfNROBxIiinPldOPsDgSc8eALTfz
	KUrBnfQ+DYozoXK9mRf+p6Tzzj
X-Received: by 2002:a05:7300:c00f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-3856e63b194mr45018303eec.13.1796191767545;
        Tue, 01 Dec 2026 22:09:27 -0800 (PST)
X-Received: by 2002:a05:7300:c00f:10b0:384:bc32:fe6b with SMTP id 5a478bee46e88-3856e63b194mr45018286eec.13.1796191767060;
        Tue, 01 Dec 2026 22:09:27 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:26 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:12 -0800
Subject: [PATCH ath-next v5 03/12] wifi: ath10k: shorten the recovery
 timeout to 10 seconds
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-3-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=1360;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=btfWnBY4VxyQSS4Io79nt93ZFG9WrZslz0YUh4FKXmY=;
 b=l9vPAVmurz66BcGqVT32qMJ3xDEAe89BY083Ush/PK/rU/7i9UHfXrn14BRFqXZiSuamWUW+h
 ZDmPiQfHaBUD0HFLNxfAjLG2YJ0xIJzMjObq7DVK2GFx5oYPp7dmyYf
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX1Utna+dHLeb9
 5fM0tynctW+CC1LZwGJB+795XOrerska8uoKDuxWFepwhM7zWDa0bpm9lsB/yH6PpGSloWmIdwC
 zbrmwt8ySNXeYRAwjGyBfr+OfxwmIWNY6N/79GXqgjw3BL3uxTonMDcd1SYLNOH9sv7YqUmHp5q
 IwdMTB2aNrKl4RzUVAApVIhxy/yE1zN40JDBs2tsv0zUewb+2pwmYPrfGOg6rHZdfqh02BrcFlM
 k9oljJ8L4oJg+hGPSfXRY2vX7YMjokpVNJ1omFIgnO8ynyWr5ZmFUZbc/L1SKv6VgCdDZb3PzJh
 7T/fnUQOviwK84qdgpGCzEOK4n661vEUg4FE2AK9EYk0Wp5EihDDsyqUysygauvWgiYyYcJYen8
 dh5wfkr+azVVyeWo+kdoqh17eqVmcoB2DRQQGXlQBXQnA74ALG3C4P2+Y+PS7yT0ijV1CXbZqDV
 3sVEbpjWRncG4zprSOQ==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fb618 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=x9xSq-7xJWTp6YDNavQA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXxzN40Q+dEawd
 R7hsb9JCTAeCRepID2Y2qNK2hfuizfKT5J/zRMCPoqDmfCg5UtT7G+EL+Si4/IqDIX8NAX24qnx
 FOLj9ALdfa/eagevbgKZHkIXDhiwaL0=
X-Proofpoint-ORIG-GUID: meMx8JJQndL5Qd5Bv4hjsBxDKBJwWYBT
X-Proofpoint-GUID: meMx8JJQndL5Qd5Bv4hjsBxDKBJwWYBT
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
X-CRM114-CacheID: sfid-20261201_220928_802749_F1B52C3C 
X-CRM114-Status: GOOD (  12.42  )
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

A recovery that does not complete within ATH10K_RECOVERY_TIMEOUT_HZ
(20 s) marks the device WEDGED. Some platforms configure suspend
watchdogs as low as 25 seconds, so a recovery stuck during suspend can
consume nearly all of that budget before the device enters
ATH10K_STATE_WEDGED. That leaves insufficient time for blocked callers
to exit and for the driver to complete the WEDGED transition and shut
down.

Reduce the timeout to 10 seconds.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index 2e100dd246e2..3e4d19289de1 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -87,7 +87,8 @@
 				  IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER)
 #define ATH10K_ITER_RESUME_FLAGS (IEEE80211_IFACE_ITER_RESUME_ALL |\
 				  IEEE80211_IFACE_SKIP_SDATA_NOT_IN_DRIVER)
-#define ATH10K_RECOVERY_TIMEOUT_HZ			(20 * HZ)
+/* Keep well under the 25s suspend watchdog some platforms configure. */
+#define ATH10K_RECOVERY_TIMEOUT_HZ			(10 * HZ)
 
 struct ath10k;
 

-- 
2.34.1


