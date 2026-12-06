Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616E8606A31F
	for <ath10k@archiver.kernel.org>; Sun,  6 Dec 2026 15:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=adIWXC2Y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJ5jhBzj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:Cc:Date:Message-Id:
	Subject:Mime-Version:Content-Transfer-Encoding:Content-Type:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JxpEZlZZD7MMLOZEk+suf9e3445u9+YEybx1+vZePrs=; b=adIWXC2YCHS2biD9yQ6i+gE4tq
	SbCI7B1ObW9YTh30Q6kGHNLjwm+XVKDpYa7F8oEseu/16Guc37GQVHw8+Z708Q4R0Ipq01ybmU10t
	RAt7h4mlszGhSV9S1VtmD6ucjL02A92BZD4T+oVfSNEL7HGLW0Gvth/WLcfbzcWHWLtlpuVBDzYg3
	rJJX2/Tq5EzPU9u1lvXA6HZx1U1HW4Yv+t+MH7OrnUjFj3ZMmt9FUMkbBgCaWji/AYDZMIwVJ6gbR
	26fSG6lrKcPbtUGOiU0XMT75avGoU5pB1FR8BRxasCg20g8hBjqD93vmrErOFaKEMiwF2vxxxi6si
	RL9mLH6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaEB3-00000003iHZ-3icQ;
	Sun, 06 Dec 2026 15:29:25 +0000
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaEAx-00000003iGq-1oL7
	for ath10k@lists.infradead.org;
	Sun, 06 Dec 2026 15:29:21 +0000
Received: by mail-yw1-x1129.google.com with SMTP id 00721157ae682-8b4d07494b0so36124707b3.0
        for <ath10k@lists.infradead.org>; Sun, 06 Dec 2026 07:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796570958; x=1797175758; darn=lists.infradead.org;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JxpEZlZZD7MMLOZEk+suf9e3445u9+YEybx1+vZePrs=;
        b=MJ5jhBzjgb+6mMF4P7HaBzeiM3xUxzFWQjimSySmdz0Q4Zl2ZQNW27W87mfGLgQNlu
         ZwA4Bp4TIRpQ9lFctsYuJhpzPGc+e3KhGNTWoNVAI3uJHYNO2JCwQ2ZYF0m0MrUEEhpR
         PdJwPGN0Kvdd55hE6RIdTRV11DJ2xhV1aVAQV7UJzdqpMOKaKNTDUWdNLRsaAY87dlZk
         EQksGJ9/X/og/dghbnOolTt9TIfXo0GtkZHO5AymBOiyNsvOGXOMVsd/gNdu5wQPIstA
         fcQa65yC7eutzU+NrMR7pI2mFWNVtN0D9/YlvYjmdHIlaeUVOaqM++1b1jS/xI081Lvo
         P6XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796570958; x=1797175758;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JxpEZlZZD7MMLOZEk+suf9e3445u9+YEybx1+vZePrs=;
        b=qW701Pg6iOO3CRCP9yvRe6WvG9j1kzeNZCJ3aQxsmxiZbeythnwk/xr2nKsqQCY9k9
         2q3CAk/XQX11b2j0E9gc08rNBXOiH51dkyyuxeFCVvX3JSrQuCUIhjeV64GXZIlgTcm8
         eHnn0wNwIDQFZum/dDvMwd1mqkiEitn3jlU0HOQejtrhMU5Ohqsziizxg3TeGDlnzVFi
         IxfAGqBCiP1OMececF5zk8g/T8RusZ0z/Q0MdWAKMEtSsLZYxnMkOFtlzCsS0AC2VSoz
         eZBvk8SUJ8TeZamKSKfp+kOccYB7ZDEVYwY6GqJpwRR4u9/vQjQ5qa3NiZ6N9t2hlXvr
         10Vg==
X-Gm-Message-State: AB4q+uH3LtGtQp10lFGU+NdCpBlyX4P5bE/CtIoteJcLdUZvvwd6ueTC
	Gw0KyFs3SPJbdYzMRvD+vXIjzNGx8knkug4kZpVSZl/3mRqFv7KrPXfmxH3nFKzPw+U=
X-Gm-Gg: AZFdTZdm025bzX7kbLm23OvCJ6ID8SicpkBw/pfwnJuF7XBgxPXpaUpLUeBjqUzN/3M
	NhyIOHooEApKsCeLyju7fAmEOOe6kB1//YzBxlGjYc7RQ4ItObhMWO9IHa6VYcDWvyOj8e3a7s9
	Fa/BzMoJv+rIqfCX5j9F7jzTkK8VvqF6Qv5xhfcCU71YSrmD2YlRW3LrxKXhVSxU5H4oRLyzyhi
	jUSp/jAPSYMTe0KeSRsJKEqFmPgXPdirsOYq92S/mf0+D+cEWnkzqxK1G7H5qDT5XBfiHJ07Njj
	DBQSQ6HuPlr+ev36uYO5OUV/pE+kc3pz/XHBG9LY3zT5SX8AdDuGAp8b1UiGHtesZQmKWP02h3M
	mddE8S7LLgzfJB9ZPjscx+9p/qMLP/EfnW0aAFUfXI21e3WGoscipTFxPxsb57QNbEaAKqa4Rmm
	OjtvQUfcPbF0ttEfyHTSzWv17j2FgbV441sVnxlyyn2OjrNpxE+87UXg1teHpuvxqzYGmRwCAyO
	/XUYMnbBoVKkW3W6zZj0ZKXPla6ybZhpzJb2eVIMyeigXkvILIcBnfyNCRUgrMSzuvco5MbkH7h
	Xpq1z1S3xBh2aJFtuxjogULm9Bj+QoqGjqsu6uhCl/JR02tVoPHl2rV9jvDxebWPs8Fpf4Rfnc1
	iZ4AdiB7qVFDl
X-Received: by 2002:a05:690e:140c:b0:67c:744:f66e with SMTP id 956f58d0204a3-67f6ebfadfemr3181770d50.9.1796570957879;
        Sun, 06 Dec 2026 07:29:17 -0800 (PST)
Received: from smtpclient.apple ([2600:1700:a136:4000:20d5:e33e:b717:3d00])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be017fdsm3381476d50.3.2026.12.06.07.29.16
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 06 Dec 2026 07:29:17 -0800 (PST)
From: Hatem Alamir <hatem.alamir.90@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: ath10k: WCN3990 (HL2.0) firmware asserts in
 _wlan_mgmt_local_send_by_pmac after monitor vdev up
Message-Id: <FB65F4B3-E663-4BF8-90B5-4F6731EB8776@gmail.com>
Date: Sun, 6 Dec 2026 10:29:06 -0500
Cc: linux-wireless@vger.kernel.org
To: ath10k@lists.infradead.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_072919_575944_A7314596 
X-CRM114-Status: GOOD (  16.31  )
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	LOCALPART_IN_SUBJECT,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On a WCN3990 (SDM845) device, putting the interface into monitor mode
reliably crashes the firmware about 1-2 seconds after ath10k sends
WMI vdev up for the monitor vdev. Without vdev up the firmware stays
stable, but no frames are received. I'd appreciate any insight into
what sequence this firmware expects for a monitor vdev.

This follows up on the August 2024 thread "[question] is it possible
to enable monitor mode /packet injection on wcn3990":
https://lists.infradead.org/pipermail/ath10k/2024-August/016000.html

Hardware/software
-----------------
Device:   OnePlus 6T (fajita), SDM845
Chip:     wcn3990 hw1.0 target 0x00000008 chip_id 0x00000000
Firmware: QC_IMAGE_VERSION_STRING=3DWLAN.HL.2.0.c8-00025-QCAHLSWMTPLZ-1
          qmi fw_version 0x200e0019, build timestamp 2018-09-28 06:17
          firmware ver 1.0.0.570 api 5, htt-ver 3.56 wmi-op 4 htt-op 3
Kernel:   Mobian linux-6.12-sdm845 6.12.90-1 (uname -r: 6.12-sdm845)
          CONFIG_ATH10K_DEBUG=3Dy, debugfs=3Dy

Reproduction
------------
  ip link set wlan0 down
  iw dev wlan0 set type monitor
  ip link set wlan0 up
  iw dev wlan0 set channel 6

(Same result using airmon-ng, with NetworkManager and wpa_supplicant
stopped.) Normal station mode works fine on the same firmware.

Crash
-----
The assert is identical on every run:

  qcom-q6v5-mss 4080000.remoteproc: fatal error received:
  err_qdi.c:456:EF:wlan_process:1:cmnos_thread.c:3921:Asserted in
  wlan_mgmt_local_txrx.c:_wlan_mgmt_local_send_by_pmac:409

With remoteproc recovery enabled, ath10k recreates the monitor vdev
after each restart and the firmware asserts again, so it loops (I saw
"handling crash #23"). After a recovery, fw_stats reads back with all
rx counters at zero and tcpdump sees nothing.

Log excerpt (debug_mask=3D0x12, prefix "ath10k_snoc 18800000.wifi:"
trimmed; from the broadcast-BSSID run below, the unpatched sequence is
the same plus the txpower lines noted further down):

[  347.390852] mac vdev create 0 (add interface) type 4 subtype 0 =
bcnmode per-skb
[  347.390871] wmi tlv vdev create
[  347.401418] wmi tlv vdev 0 set param 48 value 0x1
[  347.415654] wmi tlv vdev 0 set param 1 value 0xffffffff
[  347.416127] mac chanctx add freq 2412 width 0
[  347.416176] mac vdev 0 start center_freq 2412 phymode 11g
[  347.416190] wmi tlv vdev start
[  347.432165] WMI_VDEV_START_RESP_EVENTID
[  347.432383] wmi tlv vdev up
[  347.432402] mac vdev 0 cts_protection 0
[  347.432411] wmi tlv vdev 0 set param 26 value 0x0
[  347.448796] mac chanctx unassign vdev_id 0
[  347.448842] wmi tlv vdev down
[  347.448892] wmi tlv vdev stop
[  347.453172] WMI_VDEV_STOPPED_EVENTID
[  347.453293] mac chanctx add freq 2437 width 0
[  347.453328] mac vdev 0 start center_freq 2437 phymode 11g
[  347.453342] wmi tlv vdev start
[  347.464209] WMI_VDEV_START_RESP_EVENTID
[  347.464519] wmi tlv vdev up
[  347.464551] mac vdev 0 cts_protection 0
[  347.464565] wmi tlv vdev 0 set param 26 value 0x0
[  348.507745] qcom-q6v5-mss 4080000.remoteproc: fatal error received: =
... (assert above)

The quiet mode command does not appear in this sequence, so this looks
different from the quiet mode crash discussed in "[PATCH 0/2] ath10k:
WCN3990 firmware workarounds for WLAN.HL.3.2".

Experiments
-----------
1. Unpatched: assert ~0.1-2 s after vdev up, recovery loop.

2. Monitor vdev excluded from ath10k_mac_txpower_recalc(): without it,
   the monitor vif's bss_conf.txpower of 0 (not INT_MIN) makes the
   driver log "mac txpower 2g: 0, 5g: 0" and send pdev params 3 and 4
   as 0. With the change those commands are no longer sent, but the
   same assert happens. So the zero power limit is not the cause,
   though skipping monitor vdevs there may still be worth doing.

3. vdev up skipped for monitor vdevs on WCN3990 (in
   ath10k_mac_op_assign_vif_chanctx, with the matching vdev down in
   unassign guarded by arvif->is_up): no crash for several minutes,
   logs clean, but no frames in tcpdump.

4. vdev up sent with an all-zero BSSID instead of vif->addr: same
   assert.

5. vdev up sent with the broadcast BSSID: same assert.

Diffs for experiments 2 and 5:

diff --git a/mac.c b/mac.c
index 97e0a75..b82cfa6 100644
--- a/mac.c
+++ b/mac.c
@@ -2999,6 +2999,12 @@ static int ath10k_mac_txpower_recalc(struct =
ath10k *ar)
                if (arvif->txpower =3D=3D INT_MIN)
                        continue;

+               /* monitor vdevs don't have a meaningful txpower (it =
stays 0),
+                * and a 0 limit crashes WCN3990 firmware when it =
transmits
+                * its own management frames */
+               if (arvif->vdev_type =3D=3D WMI_VDEV_TYPE_MONITOR)
+                       continue;
+
                if (txpower =3D=3D -1)
                        txpower =3D arvif->txpower;
                else
@@ -9001,7 +9007,16 @@ ath10k_mac_op_assign_vif_chanctx(struct =
ieee80211_hw *hw,
        }

        if (vif->type =3D=3D NL80211_IFTYPE_MONITOR) {
-               ret =3D ath10k_wmi_vdev_up(ar, arvif->vdev_id, 0, =
vif->addr);
+               /* Experiment: WCN3990 firmware asserts in
+                * _wlan_mgmt_local_send_by_pmac when a monitor vdev is
+                * put up with its own address as BSSID.
+                */
+               static const u8 bcast_bssid[ETH_ALEN] =3D {
+                       0xff, 0xff, 0xff, 0xff, 0xff, 0xff
+               };
+               const u8 *bssid =3D QCA_REV_WCN3990(ar) ? bcast_bssid : =
vif->addr;
+
+               ret =3D ath10k_wmi_vdev_up(ar, arvif->vdev_id, 0, =
bssid);
                if (ret) {
                        ath10k_warn(ar, "failed to up monitor vdev %i: =
%d\n",
                                    arvif->vdev_id, ret);

Questions
---------
- What does _wlan_mgmt_local_send_by_pmac:409 check in this firmware
  branch, and what is the firmware trying to transmit on a monitor
  vdev at that point?
- Is monitor mode supported by WLAN.HL.2.0 firmware? qcacld-3.0 on
  Android is reported to support monitor mode on this chip family
  (con_mode=3D4), which suggests it is, if driven differently. Is there
  a vdev/pdev parameter or command ordering ath10k should use for a
  monitor vdev on WCN3990?

I can test patches on this device and collect a firmware dump
(coredump_mask) or further logs if useful.

Thanks,
Hatem Alamir=

