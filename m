Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85388606A684
	for <ath10k@archiver.kernel.org>; Mon, 30 Nov 2026 14:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BCzalZGo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9TIhXGh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LV78SkP4Ao7S5S6MZgDtDAu2XoeguXFaKcf/5kCs8AM=; b=BCzalZGoCJqc21
	DTOi8+B7qlWxiKB3HLgMkiyxLPR0rz+oKEuo8dn7RYjJSmGbrYn9KMLH56arEIwEzVQFaVndKgNGA
	WZEBiVpd4r+z5WGSIgAniwwxQJxYWfnFcAkiZJVs+vVZR82qaGunpvHsM/UPMnl4elyCSf2mlp3+X
	6GG+cyaC0/0A4gpKl5UQfIWPZkeyLv5aJc9iVUYdqU4J81CjmJgbkFXshDRpc7E+Gn2D9MflrsdtS
	HtSZN2Fm0vQcaNtJ6COvsk87K/Na1nDwSPzWTLRifFdZBFzNd2EpzOhZ+mYdhVVSRVLLGwoujDn5c
	WvnbKXaNq2OCHIwe7KrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2n7-00000004yOJ-3OWl;
	Mon, 30 Nov 2026 14:55:41 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2n4-00000004yJq-2qxd
	for ath10k@lists.infradead.org;
	Mon, 30 Nov 2026 14:55:40 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso75708485e9.1
        for <ath10k@lists.infradead.org>; Mon, 30 Nov 2026 06:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050536; x=1796655336; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LV78SkP4Ao7S5S6MZgDtDAu2XoeguXFaKcf/5kCs8AM=;
        b=h9TIhXGhTUO/uGQR3IW5BANoGLrul3I3C8os0p6CoIQWNxLyAEC7RlUYOhKbZkSnCE
         J/aZmP153OTCJPSNFtN8+YRmn084yrgNU7aT+XkOZSeHP94uE70XpUeDNXVbckuS3I/1
         HBkN5qYwUzZ9a3c9dncB/UkoxLdJTHbmB4K+sp1CYL5OE5EqIobp+Ow7Tn5jSfDPc1d9
         kBKvZJw0BJmBujAVPqyPPclxpqBn6KPsCfj44i+iDGn01x1d62q02WgSlwTbaprGmkEe
         gLxpCf3wVwdzaCUsKM9aSuSLjDoOwDyZCbaPIIapGyguHVMxJ56HRWdl1/4SuETd0FsB
         AD/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050536; x=1796655336;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LV78SkP4Ao7S5S6MZgDtDAu2XoeguXFaKcf/5kCs8AM=;
        b=xprL9zrO1YTaya6HsgTSb/gLCny0zCHBK0P37VMeAf/d98hGkU8cDEa/S7R181VAuW
         HPc2rYaIFXz7zBva4jRSpBwXFfNuHzO1M+kUv0Mt72HhdC8oiS6ivBNmiv1vxs8hciWT
         WDFT6AaTcSvOsKVkDtyX9uxAr/ARc6Cnhmkhdxa3GOpfvtocqA1+pEEToYuSnq5UcPRM
         L2F2m88h7OhlaPVdvibvvQFACM6/A7+ZXcNJcMEbRKZJpqwMn0xETygyyqG5yWEc4vYR
         foE0XG8pn5vi5Eykea4u8XijH1acI+vZYL+5injM9N0Dc33LdVVv9kbY+b9EDmrFVhrY
         tymw==
X-Gm-Message-State: APuU4Z/g1PiL7ElCwE9hYBZzvYDXHM5qv/6xktmYZ+uatnfpEsr1IAO+
	6AEQdFqa5vGTLp5I0HSrMsEmRZGEeCFI5Z5cBmO2Lkwkg7pCIFmOxIloS259vw==
X-Gm-Gg: AZFdTZf+tBQvG/vQUwDRMub5o9GT6w/GsAb3x06593ciJD4R4h3Gt49B4gyhGz7p+7W
	Zd3090zuEEwN5zVBCL26vi/Bn/lOynkBNNZWArF7Z34tId3oaJ/dqVYdXju6GrN906K9i2STtfX
	S9E5twoh/0iA9iuYxAs+lSo1TKUFVIa3s3OHa6Iq6lXUvxGe2JSwKPoAmvfT7k2rZzfamtXmOST
	4+p2SwQi7jud1XYkeiHNtsNxjqlFlqIvIcAFt1ZxonZmgPMQVIQj3UU8zchGxZoCu62n4GzdM9r
	YQ4CuYSDAKRVUIlYZHyVhAxsM0d8bUDBfQNdQ4Hkj9UvAdrbDtRn8cEP7EyBZeGQw+RUENh+8wJ
	RZtnKbUg2lkwGM/qMMaZk/43Uxppn7Sb4GMsQJ8skT0H/ksMO5hE+41Cmzl8YKExpKGbtDJL9w/
	iEmO7cj+yQMvP42XG9Z6xBLYkG+Hp0OTf3TdoqPZXEZtxbkwZFO1T79YHosDwXud2dOLKimuEy3
	QJh4rXECn51eioOLrgJ5ZJzbo66Qvmad/M+GIQrCDc91dM6zsKf7A89OH7BoC8zcYxYH397H/v7
	9OduT3SHHGI4IxFFvnIJZaDJ3BcuzKosInFo9cVtaK5rb7BLkDOic7VLQTD2WztFUm3CdyitVhG
	FsXRKxiC+bIDbL6CHoaFAg8zk6JFVwqezkPwlyly7y3BneVDDrA==
X-Received: by 2002:a05:600c:a085:b0:4a2:526b:d410 with SMTP id 5b1f17b1804b1-4bb8881092bmr687810465e9.13.1796050536066;
        Mon, 30 Nov 2026 06:55:36 -0800 (PST)
Received: from [127.0.1.1] (freebox.vlq16.iliad.fr. [213.36.7.13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm65091355f8f.42.2026.11.30.06.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:55:35 -0800 (PST)
From: Nicolas Escande <nico.escande@gmail.com>
Date: Mon, 30 Nov 2026 15:55:04 +0100
Subject: [PATCH ath-next 1/2] wifi: ath10k: disable thermal reads on
 unresponsive firmware
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-ath10k-thermal-v1-1-e6c41c772b6c@gmail.com>
References: <20261130-ath10k-thermal-v1-0-e6c41c772b6c@gmail.com>
In-Reply-To: <20261130-ath10k-thermal-v1-0-e6c41c772b6c@gmail.com>
To: ath10k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, effeffe99@gmail.com
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_065538_761906_07596DAA 
X-CRM114-Status: GOOD (  13.29  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It has been reported that WCN3990 with WLAN.HL.3.3.1-00694-QCAHLSWMTPLZ-1
(at least on a Motorola Moto G 5G Plus SM7250) does not respond to the
WMI_PDEV_GET_TEMPERATURE command. Meanwhile, sporadic failures to read
the temperature have been seen on at least QCA9984 and QCA9888.

To handle unresponsive firmware, if the first 3 temperature reads time
out, stop trying to read the temperature and return -EOPNOTSUPP early
on subsequent calls. If any read succeeds, assume the firmware supports
thermal reads.

Tested-on: QCA9984 hw1.0 PCI 10.4-3.10-00047
Tested-on: QCA9888 hw2.0 PCI 10.4-3.10-00076

Signed-off-by: Nicolas Escande <nico.escande@gmail.com>
---
 drivers/net/wireless/ath/ath10k/thermal.c | 10 ++++++++++
 drivers/net/wireless/ath/ath10k/thermal.h |  2 ++
 2 files changed, 12 insertions(+)

diff --git a/drivers/net/wireless/ath/ath10k/thermal.c b/drivers/net/wireless/ath/ath10k/thermal.c
index 9bb486f8e920..96fd769aa0a3 100644
--- a/drivers/net/wireless/ath/ath10k/thermal.c
+++ b/drivers/net/wireless/ath/ath10k/thermal.c
@@ -75,6 +75,11 @@ static ssize_t ath10k_thermal_show_temp(struct device *dev,
 		goto out;
 	}
 
+	if (ar->thermal.read_timeouts == ATH10K_THERMAL_MAX_TIMEOUTS) {
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+
 	reinit_completion(&ar->thermal.wmi_sync);
 	ret = ath10k_wmi_pdev_get_temperature(ar);
 	if (ret) {
@@ -91,10 +96,15 @@ static ssize_t ath10k_thermal_show_temp(struct device *dev,
 						ATH10K_THERMAL_SYNC_TIMEOUT_HZ);
 	if (!time_left) {
 		ath10k_warn(ar, "failed to synchronize thermal read\n");
+		if (ar->thermal.read_timeouts < ATH10K_THERMAL_MAX_TIMEOUTS &&
+		    ++ar->thermal.read_timeouts == ATH10K_THERMAL_MAX_TIMEOUTS)
+			ath10k_warn(ar, "firmware does not report temperature, disabling reads\n");
 		ret = -ETIMEDOUT;
 		goto out;
 	}
 
+	ar->thermal.read_timeouts = ATH10K_THERMAL_MAX_TIMEOUTS + 1;
+
 	spin_lock_bh(&ar->data_lock);
 	temperature = ar->thermal.temperature;
 	spin_unlock_bh(&ar->data_lock);
diff --git a/drivers/net/wireless/ath/ath10k/thermal.h b/drivers/net/wireless/ath/ath10k/thermal.h
index 1f4de9fbf2b3..c25795307363 100644
--- a/drivers/net/wireless/ath/ath10k/thermal.h
+++ b/drivers/net/wireless/ath/ath10k/thermal.h
@@ -10,6 +10,7 @@
 #define ATH10K_QUIET_START_OFFSET       10
 #define ATH10K_HWMON_NAME_LEN           15
 #define ATH10K_THERMAL_SYNC_TIMEOUT_HZ (5 * HZ)
+#define ATH10K_THERMAL_MAX_TIMEOUTS     3
 #define ATH10K_THERMAL_THROTTLE_MAX     100
 
 struct ath10k_thermal {
@@ -19,6 +20,7 @@ struct ath10k_thermal {
 	/* protected by conf_mutex */
 	u32 throttle_state;
 	u32 quiet_period;
+	u8 read_timeouts;
 	/* temperature value in Celsius degree
 	 * protected by data_lock
 	 */

-- 
2.56.1


