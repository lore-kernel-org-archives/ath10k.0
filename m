Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED11606A697
	for <ath10k@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YYC8ylmU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QipIK+Fd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DjD8koLQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oo472LNui1VZUkRkBvgsRmMfrHXOxlg9VtpksPLqQGM=; b=YYC8ylmUKuGcIN
	5XDIHBVD+s1w/gGZYERubtyhmbE2W3tbZF1WGHjPNfC2Gdq00qT/siRO+rA49oSmZs8e86eId66HR
	3LDy7MT+2z8TS2QyO/HTsPWcBHisz++gRH7V3puFw3QrvVMnojjjYec8QvbVouHNP2KEzZ6tKCO/U
	gf4qbi27LBTuKddwj7OMmAA3QXwyQTkJmtMoTw3mCvnH9Pc1ZmLmoCSn+Sft1EkOORwxwr1QPSOs+
	f+q0H+YsDYE8KaLdHvoQEhIgyaMmqm4RCo0ATj2jvQdsfNNTGfMko4O18Y0wMm6SxpYvNxpt2VOLm
	ZjDyTHFCQX+FA/jteoqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdXA-0000000ALy5-3if4;
	Wed, 02 Dec 2026 06:09:40 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdX7-0000000ALrT-0Oo1
	for ath10k@lists.infradead.org;
	Wed, 02 Dec 2026 06:09:38 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u5Ca327190
	for <ath10k@lists.infradead.org>; Wed, 2 Dec 2026 06:09:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oo472LNui1VZUkRkBvgsRmMfrHXOxlg9VtpksPLqQGM=; b=QipIK+Fd8ke03WRj
	A3ejCkhXazh4MPnPxvLYqNyVcj94vRUPKzr9CsjZ0xb2H9um/SE8tY8rUxLvvPB7
	WWL6KSPvmf+ccCXREtsJMb1Y6x+JLhlAduwrk28pFOXJ0j5SiQpDRBd0pNLkVF0+
	L+Uj3TGwiUy5YmuhR3Zq8vas/1E6inS/nQx6Cf7RVa7UvEP4VVCT6M+mrMq0mS9W
	mpTQTXSkJaeMUT2X5HknF6dN+xb1xGfUZeu3YPJa9ooBrEHzs8tRJFsZUQzJzExl
	exiBPso6EKMIk/+80XCpZe4pnX4sDFPPinNqmDm6rxzyAjrHLcpFcpX4CWAHoupC
	OJUfew==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kya2n7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath10k@lists.infradead.org>; Wed, 02 Dec 2026 06:09:36 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so12081305eec.0
        for <ath10k@lists.infradead.org>; Tue, 01 Dec 2026 22:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191776; x=1796796576; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oo472LNui1VZUkRkBvgsRmMfrHXOxlg9VtpksPLqQGM=;
        b=DjD8koLQ6Ewf115n/yDC/6C8MVqzB20PeBBHL0kcU6q/5d/kHs/T4/4tJaih4ddN6T
         MlJZxsXPUk/sG3mLQ2xf8dUoLMiusoBUF6i76+os10M96IXCDXpHysgDJ4uAaxI12EJb
         N4WW0psKhn+8KSW7DR1wfJu5gpoa64xFCYGIqQM9I4upG7t5dDhih0LTtxv3GJsCLitB
         b/umqbqX8QOXDzxPG/sOTCfFO2BeNLhIwr4vVT+VSpMoV/0PrGKj1GXHYH9qVEhQIrTp
         vl/ZKMsWJsYboaoBXG2tlqZQItPWfAyuESD/qBIKG+coay8ccdc7pGLyV5de5MJ1HNkK
         iUKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191776; x=1796796576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oo472LNui1VZUkRkBvgsRmMfrHXOxlg9VtpksPLqQGM=;
        b=mmsGkH8+t9Us/bBHCsJSq4AfioM4Ljp1kCS5o90w6spCJUTsRlZVp7I3izCkp7+UVQ
         aUVpVDOD1Hn2iS0TMe8XKHHcbxl5RQsFhe8BC9ovdXeVjkyuWtttRF/KWxatRHR/tdda
         C8hgRkVBjCcfX+Rw7IrLwt474jQDLf9jdNQRZuHWV5fPYjZfI7pqKCRgWrxLGwJen0bc
         AKKre6PFJBAykn2VenmzaQGdag9jRgn19zD9kwpgc715wPu7UFV8+n1dDa4BgInlMVkw
         +L97NgTugdPAdKj7ixasU2KrC+StrxPxRm5KuM+YwXyCGtv4qdDXnPocuoqn8B2uGfcS
         pkjA==
X-Forwarded-Encrypted: i=1; AL+hErHErXMDC19woR07j7B6j+MAYm6IUStJYSqEFATrnzMGeAT/jOOxWn+WbJk/lpCfPNK3h286s3E=@lists.infradead.org
X-Gm-Message-State: APuU4Z/6kkifKNjKWtugDyid8PODSC79jxxMZOypCpCEpJT+vUZvNory
	YlKU4TC50woxM3QN8Uo6HFNUAPAbjm7Z33JmH5R+F/qCqrjEtyQ2Z6oWH8HVQZL/5ej1z+Vrk4+
	Zw2SqfY/DUZt2uFx2wcimOiSY/T8+c+00DqeGURfZ1kVXYQVZ2p9wOZtxJFEklPy1
X-Gm-Gg: AZFdTZdhdy9leR4EuCHMIQiZG+r5pTLFJ825xEfBKAzFNTlWnRGy1urb9LZvP7DYj3w
	u0rhbmsWoIu7yntuPr6t6jF1CcUzJKeNUxS1qR3T0Ipbzm81ooC5QrTArei6Rg/sC4rZFf8u3RL
	s3IsHaDe6pK+yN2sn2MOYcsoA3GEf0jG6yLmcrf0UQ/ST56CIo0wLSCEXkv/JZbAVT1dv7km+I8
	b+mf7abBbZe61DdFwfgz5guAmlzamjdv1R5S8b15rt03GZSKgeNXSzemfmDuWynCq4QFSnjB6FA
	mfhyNI2BgjaVeSppEmvXtvnfPysguVFgoqFWKkGENlMYhfHJD9Dr9YH0ieARuEdqauTiZe3o2CL
	drk12RdN5RwVWX8ycu2g3GdGSILeBf5ihLX2xLV2YA0zvOQ5I5jTu06WZ+t29j0OlxdYhngcDjj
	PbjbcWNb+V0VACH4oPPBZDh3GE
X-Received: by 2002:a05:693c:2181:b0:385:5ea7:73f with SMTP id 5a478bee46e88-3856f94ed95mr40727195eec.7.1796191775648;
        Tue, 01 Dec 2026 22:09:35 -0800 (PST)
X-Received: by 2002:a05:693c:2181:b0:385:5ea7:73f with SMTP id 5a478bee46e88-3856f94ed95mr40727176eec.7.1796191775118;
        Tue, 01 Dec 2026 22:09:35 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:34 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:19 -0800
Subject: [PATCH ath-next v5 10/12] wifi: ath10k: reject scan requests while
 the device is not running
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-recovery-v4-v5-10-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=1791;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=PersES4uSNF624lc+VRlFFjQk3wfpKh+M0H6aGUwvrA=;
 b=lpRMjCjZU555XBRzQzTtcTS10atglM4a7XG5O7Q4P/GsW69cb9PJZ4hWJwk7sCVepvblTwgTr
 hcEG+PLgTnpCyahedUdjWq7BVfAhsjCrbqEgIFAlE2oEKLYEDmWCF2l
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fb620 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=bVNB9YUvG8vYEfrUsegA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX6AN+Fl5dUAYI
 bSMx4aA3+DiaFUgjns7T4GL//lMsbzFI1bQGFPc7XoFzg4e95GYd1lwG8nCcdIfhCcodJuza/lJ
 /6/o1QBD4Om1+/vC2e/rroezRq3/FWw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX1AqvubojUm5Z
 nOyPth0nbTMTT57JcCKiVZ4Wztz5bLAaZG4WjYzUfTOLz78Gp28iZmC0oalD7kQS+Kkk803nOyi
 qBiY5RxzvojE/1/44BoGGvfnIQLPTu+hznMupCsWIhnwdkIYvSUTbx+2MG8hd36mwiJy9kEnGJH
 f/qmctn/+QYKftYOi9ov38s9g/o2p3xpd8leSGyMhMB4Ac8hu/cST9cffM2wHRDjyaYh9Jq34cK
 LUlFM/k8fYq9EX+DhhDPsw84Bv1RfpwNlqsvlt/FOCT07cx909pwmLEiwMGMpcyqkT0wAERZ1kj
 K4khu8VHdKPWJ0P3+xGaW0NNN4x4mAnh9rUVhHZGkpYCTdC+vZMcXrY6E9qDAxDDlQ+0FQfu4cP
 hiyYVbjZyBbt1TDFw0YfgsiIJWtmxGhdKmJxgq9rMUmfNNIwr/aJA0lKWdwJsi2h4f6YobnkwXp
 QgLPueSuXulqNSbhYJw==
X-Proofpoint-ORIG-GUID: UJLz1XBP_kue9ky-CvL4qOox-e1Os4NK
X-Proofpoint-GUID: UJLz1XBP_kue9ky-CvL4qOox-e1Os4NK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_220937_153172_349C94E2 
X-CRM114-Status: GOOD (  15.12  )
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

ath10k_core_restart() releases ar->conf_mutex after halting the
device, and ath10k_start() later takes it again while powering the
device back up. ath10k_hw_scan() does not check ar->state, so a scan
request may enter between these operations and be sent while the
device is powered down.

On SDIO, ath10k_wmi_cmd_send_nowait() queues the command on
ar_sdio->wr_async_work and returns success. The queued mailbox write
may then run while ath10k_start() is initializing the chip in BMI
mode, resulting in errors such as:

  failed to stop wmi scan: -108
  failed to start hw scan: -110
  failed to read from address 0x868: -110
  bmi communication timeout
  could not write board data (-110)

The BMI initialization then fails and the driver may enter the
WEDGED state.

Reject scan requests with -EBUSY unless the device is in
ATH10K_STATE_ON or ATH10K_STATE_RESTARTED, matching the state check
already used by __ath10k_set_antenna().

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/mac.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index b79f12103d3a..74fc667d5252 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -6414,6 +6414,12 @@ static int ath10k_hw_scan(struct ieee80211_hw *hw,
 
 	mutex_lock(&ar->conf_mutex);
 
+	if (ar->state != ATH10K_STATE_ON &&
+	    ar->state != ATH10K_STATE_RESTARTED) {
+		ret = -EBUSY;
+		goto exit;
+	}
+
 	if (ath10k_mac_tdls_vif_stations_count(hw, vif) > 0) {
 		ret = -EBUSY;
 		goto exit;

-- 
2.34.1


