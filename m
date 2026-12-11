Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2573A606A31A
	for <ath10k@archiver.kernel.org>; Fri, 11 Dec 2026 04:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QeV4uUAl;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=JC5zS9ZS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:Message-Id:Subject:Date:
	Mime-Version:From:Content-Transfer-Encoding:Content-Type:Reply-To:Cc:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EZUHSwbHpWmKrh1p1uYlYmJ8PhV4cQaa+3l2tKARcvQ=; b=QeV4uUAlVIHvM368PawVUQ/rAr
	3/m8mfltq3EgpFPMlt3+cJ1601lGQERk8Y67v/qlSJUHG09wH0wEvpQVg4trLZHhMruQw8ynaJYsb
	khbXkxlwkQlQYy/NlKjPqn3+AFfbCuilJVNw+lSwkzRpZecTxlREEXeviGlNSIMZBRKJNx3GdH/Vr
	SJ4wwSr9m6yySEmweAQIm2gW5Q9m1mEAmD5DjNfrrNg5KbjuyhTUrnurEGqxyIu+AMga+H99nz0aw
	oCseKeDt78lubM1SEIP1TKnUW7EZQ0I+c1u/4v3ehJdTfClY2d5ePXTf/tFLqK9rQiLMaAUu10kfq
	SfTtvz9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrx8-0000000HFDM-3AMJ;
	Fri, 11 Dec 2026 04:09:50 +0000
Received: from st-2003j-snip6-11.eps.apple.com ([2a01:b747:3001:200::65] helo=outbound.st.icloud.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrx6-0000000HFCz-3XST
	for ath10k@lists.infradead.org;
	Fri, 11 Dec 2026 04:09:49 +0000
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-8 (Postfix) with ESMTPS id 45BA318001DB
	for <ath10k@lists.infradead.org>; Fri, 11 Dec 2026 04:09:43 +0000 (UTC)
X-ICL-RepId: 01a2634a-e81d-7cd4-92fd-6ef80ab34a78
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1796962186; x=1828498186; bh=EZUHSwbHpWmKrh1p1uYlYmJ8PhV4cQaa+3l2tKARcvQ=; h=Content-Type:From:Mime-Version:Date:Subject:Message-Id:To:x-icloud-hme; b=JC5zS9ZSBEri8X0pEPPPdWUixJ6V3L/T7ouV1S38L9/JK39g60RbTfbAURzyhyCmxf9u23YDCPunX4nMC8wrAIin6ozh4awsK4cMsrKTmSxJWmo09fxE2mtKKHDPNJWL/e0KNGIE71M17ucUuwSr4OOB4AjQcBHC2yA9dMLQ0PgSWTy5zxswdWvJda4hleHsbvLoKhj/EkHT5LDLcqvOki0thUVaJ1GrkWC7zdIyrGNNC+C5XGKk9ZwKl7kdh025+FSU4eukUk2BPfyE49XelrAPwqTIvstNUs9TLvPVcQga7wRaVyxKtqqy7bbuiiM8Mt3eo4Brmpd3zgWxCTVvVw==
Received: from smtpclient.apple (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-8 (Postfix) with ESMTPSA id 5E9961800342
	for <ath10k@lists.infradead.org>; Fri, 11 Dec 2026 04:09:42 +0000 (UTC)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
From: dabijagabriel18@icloud.com
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Date: Fri, 11 Dec 2026 05:09:30 +0100
Subject: Hello,  First of all, my apologies: I used an AI assistant to help write this email. I have been debugging this for about 4 hours and I am very tired. The measurements below are from my own tests.  HARDWARE / SOFTWARE - Laptop: Acer Aspire A315-54K - Wi-Fi: Qualcomm Atheros QCA9377 802.11ac [168c:0042] (rev 31), 0000:02:00.0 - Distro: Linux Mint (Ubuntu noble base) - Kernels tested: 7.0.0-38-generic and 7.0.0-44-generic (identical behaviour) - Firmware: WLAN.TF.2.1-00021-QCARMSWP-1 api 6, board_file api 2, htt-ver 3.56, hwcrypto 1 - AP: AVM FRITZ!Box 7690, 5 GHz (channel 36/40, 80 MHz), signal about -37 to -42 dBm, rx bitrate 433.3 MBit/s VHT-MCS 9, beacon int 100, dtim period 1  PROBLEM 1 (solved): PCIe AER errors Initially dmesg showed repeated correctable PCIe errors on 0000:02:00.0 (RxErr, Rollover, Timeout) reported via the root port 0000:00:1c.5, together with packet loss and "wlp2s0: Connection to AP lost". Booting with pcie_aspm=off removed the AER errors and the pac
 ket loss completely. This matches other recent reports on this list for the QCA9377.  PROBLEM 2 (still open): latency spikes Even with no AER errors and 0% packet loss, ping to the router (192.168.178.1) is bimodal: replies are either about 1 ms or about 104 ms (very close to the 100 ms beacon interval), with some packets in between. Typical result with 100 pings:   rtt min/avg/max/mdev = 0.9 / 56-70 / 105 / 48 ms The same AP, tested at the same time from a phone (ping app, same Wi-Fi, same network):   avg 10 ms, min 2.9 ms, max 12 ms, stddev 2.9 ms, 0% loss So the AP and the network look fine, and the issue is specific to this laptop's QCA9377.  Additional observations: - It sometimes works well after reconnecting, then degrades again after roughly 2 hours. - Sometimes there are larger spikes (hundreds of ms, once about 760 ms) during a ping run. - Once, dmesg showed "ath10k_pci 0000:02:00.0: failed to flush transmit queue" followed by "wlp2s0: Connection to AP lost" (it reconnecte
 d on its own).  WHAT I HAVE TRIED (no change in the ~100 ms pattern) - iw dev wlp2s0 set power_save off (iw get power_save reports off) - NetworkManager wifi.powersave = 2 (permanent) - pcie_aspm=off (fixed the AER errors only) - Pinning the BSSID and a fixed band/channel in the connection profile - Disabling random MAC during scans in NetworkManager - Booting kernel 7.0.0-38 vs 7.0.0-44 (same behaviour) - Checked NetworkManager logs: the spikes do not coincide with background scans. ADDITIONAL LOGS  lspci -nnk: 02:00.0 Network controller [0280]: Qualcomm Atheros QCA9377 802.11ac Wireless Network Adapter [168c:0042] (rev 31)         Subsystem: Lite-On Communications Inc Qualcomm Atheros QCA9377 802.11ac Wireless Network Adapter [11ad:08a6]         Kernel driver in use: ath10k_pci         Kernel modules: ath10k_pci  dmesg | grep ath10k (current boot, with pcie_aspm=off, no AER errors): ath10k_pci 0000:02:00.0: pci irq msi oper_irq_mode 2 irq_mode 0 reset_mode 0 ath10k_pci 0000:02:00.
 0: qca9377 hw1.1 target 0x05020001 chip_id 0x003821ff sub 11ad:08a6 ath10k_pci 0000:02:00.0: kconfig debug 0 debugfs 1 tracing 1 dfs 0 testmode 0 ath10k_pci 0000:02:00.0: firmware ver WLAN.TF.2.1-00021-QCARMSWP-1 api 6 features wowlan,ignore-otp crc32 42e41877 ath10k_pci 0000:02:00.0: board_file api 2 bmi_id N/A crc32 8aedfa4a ath10k_pci 0000:02:00.0: htt-ver 3.56 wmi-op 4 htt-op 3 cal otp max-sta 32 raw 0 hwcrypto 1 QUESTIONS 1. Is this a known firmware/driver issue with the QCA9377 (for example power save handled inside the firmware, ignoring the iw setting)? 2. Is there a module parameter, firmware version or debugfs setting that you would suggest trying? 3. What additional logs would be most useful? I can provide dmesg with debug_mask enabled, iw station dump, lspci -vv, or anything else you ask for.  Thank you very much for your time and for your work on the driver.  Best regards, Gabriel
Message-Id: <063FC14F-D9FB-4D3C-A7D1-85A990B39067@icloud.com>
To: ath10k@lists.infradead.org
X-Mailer: iPhone Mail (24C5037i)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfX1fR3U18023Qe
 y7RJQzITcxcBn86Heui8W3t/ueZ9Isf+8QMff73w4Sta0A0JmyA8prMD/Ga5pvPIJg5NOycOSx8
 Fgg5Lib9ymg66CuaAYd+/2a4WU/wbDzhNvdxdFRA/8mQTxbDN3suDIDag01g7/qK411Cyw+pEvO
 /MSqFyeG4wxXk/2D+k3874e6aOHj8X0THBWD95lf2fB2qbEUd43weDMdVnjr6u5HQwgKu50QDn8
 HFGC2jmJIZ5E51aEXhUvjl3htkX6i2Aj/dd49lUz21zz9zO3kPrhzggDCJEt0Zefvs0l8lhX9Pt
 Tox2PJO7FQx3JeilhTavKtS1wc5zOdqREBZSLsIAD54Tu7AT+aJh9f/OXnELlk=
X-Proofpoint-GUID: f5KkA8SbYEg9SvlXxFXrBcHjLKwS9DHg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfX7Qc8RIZIOvln
 Y/SjtguTJwCcLfrqAoySQpz/Cj0hp4/a4e4i+bgwmKEgvlKoAa2T6wMlwAKfYfjjH6CYdwHDcbn
 gjTkEqIsvPo5i6SLv9sgaXtEGWGD8Vo=
X-Proofpoint-ORIG-GUID: f5KkA8SbYEg9SvlXxFXrBcHjLKwS9DHg
X-Authority-Info-Out: v=2.4 cv=WvW+otfv c=1 sm=1 tr=0 ts=6b1b7787
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=DTiAz9oe2JBdm2yo:21 a=OLo57pjxZ3EA:10
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=oOa1BcpAy7oA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=c8vfPlyRl1mTKFn8zNL0:22 a=bDOeu6LTRK7_zQhwhcr3:22
 a=FARbIGBttzyj0tAlLVMA:9 a=CjuIK1q_8ugA:10
X-JNJ: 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
 K+qif2irNJNdYTQ=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_200948_964983_761F6F27 
X-CRM114-Status: UNSURE (   9.68  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-0.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	PLING_QUERY,SPF_HELO_NONE,SPF_PASS,UNWANTED_DEVICE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Enviado desde mi iPhone

