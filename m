Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462DC606A31A
	for <ath10k@archiver.kernel.org>; Thu, 10 Dec 2026 06:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ch+0/LhO;
	dkim=pass (2048-bit key) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=XnTH9lrT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T5VpOhoOfh0CF3yZSmgWu/h1pJd4IiqiVQsZmmOP/J8=; b=ch+0/LhOIp7cCNyw6ba7nG/i5c
	lrNvQgir0OIGlX2gCBJ2BRX+NY2lAIz7tLfu5rjiuc7HIm8GH5npWqJgBONOa0V/NslMusSLC5BGo
	wFrNX8YqNdxVH8PKj3ao3Zo1olmsndCUYg6dhhjXnQVpSTtdbb0M3NrgGwt0QlwAXn4Qwz2Dghwo6
	3j+2awt6j1m7iyOvNy6gioxjSFg3BZ8oNjOyxx0fMoe8DNsDANmA4SUtxMHdsqxKIH4bk9RYEG/KK
	UWe05PeZRFYTbhSdXcTk0ShSwSp8WnFPR8e5G4uaB1h22sLZQthqRpYzaKDmZhykXo/JqB5FyV3NV
	kwphBlbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXtZ-0000000Dzyw-0VmQ;
	Thu, 10 Dec 2026 06:44:49 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXtV-0000000DzyY-49y5
	for ath10k@lists.infradead.org;
	Thu, 10 Dec 2026 06:44:47 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c553fbacdfbso191494766b.3
        for <ath10k@lists.infradead.org>; Wed, 09 Dec 2026 22:44:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796885083; cv=none;
        d=google.com; s=arc-20260327;
        b=VBCyQe5e+fGhtk/QfDydE9q9t97d3NEkdDP4w1irz/+0KesHJQhmLNDjGYTnP1Iers
         0t9r9xMddjV7mBYastuW496cliVD9tqRc64jImEctDhfon2sHkKs2B+sS1W2xkoqqM9o
         5nFzkJ73NAGCE5SyEFU0NuBofYE2EK8V3E2QqhONV2CAkrXYTOvbE0ZVLFkrQ/Nm0zTw
         t000IdjXj8d6eh/CKUvS6NOPldMIpgUu9QjPIH5cJpyP2PymPUmjQ8zKEdBOyD4WbtNG
         yTFopz4UbznAe3if2vmURmwEP7j0dY15N1S4JQ7vK7O8dd/h6Gimk9+HeDhXMzKUg/1Y
         s+hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=T5VpOhoOfh0CF3yZSmgWu/h1pJd4IiqiVQsZmmOP/J8=;
        fh=ORik+cyvf4dKnEUDjsF6TMxKaucGTtBjP+kECFwvSsY=;
        b=b5GybbqVPBEZXHqjbNREACCKACbpkFXC3qbkHxykBLs7JaYlqzOQK1l07PcjBpo3Ux
         WIbCqXak5Zc0pnjGPoOCJR2wSVYqMXBu0iXPm4OTll6rvJKRdNY+e/h9Z85rc8NHotoD
         05TmZgNZXD2flXZJwdHnUCeHhEzqegoG1Zv0jyDbXUWVz6Q0Z9U61tHAqBy3ByOrf87l
         jzCMA05O4p8zpJad4lf2Zpms9He+g4RUsdpSwHEMOaTD+86X8+FfqccQHkq8agnD4/bT
         p9Tx7MDXUdRpi3RR8XpPMdu6Itx3D7ruItTF/uoqQnxVvtvhL8gDu8rfKooWfrwu9zc+
         X0VA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796885083; x=1797489883; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T5VpOhoOfh0CF3yZSmgWu/h1pJd4IiqiVQsZmmOP/J8=;
        b=XnTH9lrTpa4FYYbjvdkM67MqIeq+HGVkkRPJUx+qE/WY4ZNui948uy8tqaFa3KeIBo
         ul+lUxoYbCqoAWG/TSnNyT9cQ7WGyZCxEVSbxgN4vCJeQqP0yRPguG9OwYdLEz4wa3DK
         ccboKD6R2UWF2PSmkcAce9tqGVwcL9eLqOdgj68qJnbAK/o0RNv/j4s2P8RBS5vHitpF
         TX0VhgGRMMDuzN9gkvz12GO1C6pebPPlZwxv84CaXGaqsoJ67phM2BaWMgyYbBDvhNha
         g1AqeEXR573+SQ+t0uLmSFCNmnESAYDgvUaLk5SEuhobE1aAZEcPlprTaGjwCJiLKkWo
         16wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885083; x=1797489883;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T5VpOhoOfh0CF3yZSmgWu/h1pJd4IiqiVQsZmmOP/J8=;
        b=oFFdRHyr0n5F99XtWyIrvoq13ufzb2YhiOzz+swSseSyiFC2Eku+PJEqpW7DMTUevb
         kFMzqUC58ptklqgfmDb+XWfbTRcNmNAxiK62eYfJ3p/2dpwuHLFaZ7ZL4DlahmjVJjOd
         HaWa8aX+52p1aRF+4xn9kGIVfReb3nXZyyfGWX5zJdO7iTkp/y8Tkkxic/nRVJPv9eGe
         d21E/jHbP6c3+4fFhLukMqNQsznnNVg+ycRzbwt46biY2SsEAVFAq2A6b6VOTh+aEM0K
         jn2X0iRJCZuaiDKvF71LPy2dh64NfDm7jXH0Lk00oHHeixzZl0x1F3YA/qu6Dw4QipqX
         c1Dw==
X-Forwarded-Encrypted: i=1; AL+hErFZwcAkZay8c+fHWSJiQC8T/CB6nktbi3izMXKQu0dASsLwSybOHR1K1i2ibDY8hZAClSeAwCo=@lists.infradead.org
X-Gm-Message-State: AB4q+uE8mPVAyrOjrV6TbHZBVTya7ko5MMWiFDB5eLg0Tuj/+ugH8w9/
	hQA5LTU9LsgBWmhVCa8nJ8XUMEn0Gtvq+MunHuIHKZnLju+4K9DC6+NH3LdmI7P6zU/g8B5bxSd
	w2XMha1mHNmS12d2qmA5ztrkkE7NhihQUMNPzcdDXR1tfbXDtzZ3YMDtiE4o=
X-Gm-Gg: AZFdTZeD1/0jOOQqBzeoXpfcMeKLa0aQH4Zo/FY0ePz4k5UHJ+q2f4KoxxRjPLAIvWF
	IJAAXn9FgmoRVVrbGbiteAGrBnk/i8PEl3StVnGCBXS5K7/qhiULqHyimwVvS9JHq6m0qSWXpbl
	fudyATJ8DmXi5TZfEM+Aywp/zhlyIQKeJ+SOhmnAMwEaqgVkpjgcMdXCW9+8vbLp//lax+p3lRy
	b+olRtKArEX/HKecigW+1pCK4r/9gYQ7uSNYWP/w/vn4sdEoQwS+xNCWzYgELcvkBkTW7gaPsxb
	MzSsxeV/v7JhyYtKvezZTTeEXRXN5HmB/oiCsmxRLQyhsfLZykMDPYcNAXcDTrtF6Gi6A2on6Th
	KeTlXKm7DwyhSqkMMU1jcuuafKbaCOGFyRNanMySdev2I3VQmvxGYgRO+0ZsGaHXs7BlTUmfz6q
	ufdAwxfJRyTqDkE3wAwIRipeRLsNfSOd/MUuU5G5KY7yBl/DZGWNKbTQ==
X-Received: by 2002:a17:907:2d06:b0:c55:5775:2705 with SMTP id
 a640c23a62f3a-c55961e45bcmr372814366b.49.1796885082912; Wed, 09 Dec 2026
 22:44:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <20261016-ath10k-series-v1-send-v1-1-c847697b3558@nagashi.ma>
 <CAFEp6-2xY_gM=FRUp3R30TZ-NgT=-eYnyz_BPE0vxEenv+202w@mail.gmail.com>
 <CACB3TCKq--tdL6j+uGR_dxGdy-gHxQhY8p0h6xxqi_4Fd3VEOQ@mail.gmail.com>
 <c45bdcae-63da-4552-9e35-59ec6a71621a@gmail.com> <CAFEp6-36Fc15uDWSR=v+xCMhERbkhggZOBoEFTF7pAcRLz_vFw@mail.gmail.com>
 <CACB3TC+NVYPbNKeOu9aAnRaCUTTon4PAO+kp_QbLqL6qd37aeA@mail.gmail.com>
 <CAFEp6-0AJ3uGn0pR7y7+PLhjf6AMYb2aBvPpq9J3QFRk9XJv1Q@mail.gmail.com>
 <CACB3TCKw=BCtRpJQ6N=moO+qpVu-Zd+J8LfV6S8pX1JiKS5+7w@mail.gmail.com>
 <07b8af3b-53f5-4ad1-a9c8-f87ae90ac188@ixit.cz> <CACB3TCJJUMYsy=npEtv6ZHb43YpwRtSWVUVesDHN91ZK3GJXtQ@mail.gmail.com>
 <58d5c13e-3892-4042-99cc-ec7bc9f18452@ixit.cz>
In-Reply-To: <58d5c13e-3892-4042-99cc-ec7bc9f18452@ixit.cz>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Thu, 10 Dec 2026 15:44:16 +0900
X-Gm-Features: Aa3M54qm6vr7OdrFd83LbCEHNkwuAItNR4Ge1hAiIOf1SdCAbUBIT5KEfQVCWbs
Message-ID: <CACB3TC+oTHLdNW8W+1Snh3Ct4Z9S87SDYW3q92uz=EratJQ3FA@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/3] wifi: ath10k: set the PMF peer flag on WCN3990
To: David Heidelberg <david@ixit.cz>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, "Conn O'Griofa" <connogriofa@gmail.com>, 
	Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org, 
	ath10k@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Fabricio Akio <fabricioakio@gmail.com>, Tawheed Makhdoomi <_@tawheed.cc>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_224446_089564_CC670CA5 
X-CRM114-Status: GOOD (  17.40  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Thu, Dec 10, 2026 at 12:54 AM David Heidelberg wrote:
> I can confirm WPA2/WPA3 working well with:
> [...]
> # SHIFT 6MQ
> qmi fw_version 0x2009856b fw_build_timestamp 2018-07-19 12:28
> fw_build_id QC_IMAGE_VERSION_STRING=WLAN.HL.2.0-01387-QCAHLSWMTPLZ-1
> [...]
> Didn't do the mfp firmware-5 mod yet, but generally the code now goes
> mfp path with this patch, so I would assume it's good.
>
> I did the testing with mfp firmware on one of these phones and effect
> seemed to be same.

Thank you. The SHIFT 6MQ line matches the 01387 wlanmdsp in
linux-firmware (same fw_version and build timestamp). As I understand
it, these results were on sdm845-next, which carries 1/3, so PMF came
from the driver flag. Which phone did you try the mfp firmware on, and
could you tell me the file's md5sum and the kernel it ran?

Meanwhile I tested the shared file with the bit on WLAN.HL.2.0-01387
myself, on a kernel without 1/3. This is meant as the 01387 test Loic
asked for [1]. It ran on my comma four, not on the db845c or axolotl
I mentioned in [2]. Setup (10 December), steps 1, 3 and 4 of [2]:

- comma four (SDM845, WCN3990 hw1.0), with the board data vamOS ships
  for it (board-2.bin unchanged).
- Kernel: the vamOS LD-7.2 release kernel (7.2.0-vamos-7626c37).
  vamOS 7626c37 is Linux v7.2 (8d3ae59288f1) plus the 29 patches in
  its kernel/patches. Three touch ath10k (MAC address from the SoC
  serial, in-order rx A-MSDU, SET_KEY wait); none touches firmware
  loading, and 1/3 is not among them.
- wlanmdsp: WLAN.HL.2.0-01387 from linux-firmware
  (ath10k/WCN3990/hw1.0/wlanmdsp.mbn, git blob e044d8c2); dmesg showed
  fw_build_id WLAN.HL.2.0-01387. As a control, the device's own
  WLAN.HL.2.0.c10-00459 (not in linux-firmware), in the boots before
  and after the 01387 boot. The wlanmdsp was changed only by reboot.
- firmware-5.bin: the stock shared file (crc32 b3d4b790; the device
  ships the linux-firmware file), then the same file with mfp-support
  (md5sum 7218bcced78fedb354472ea6c6510539, crc32 eda01cc5). Instead
  of the reboot in step 3, I swapped the file within each boot and
  unbound and rebound ath10k_snoc.
- 5 GHz channel 44: a WPA3-only network (SAE, MFP required) and a
  WPA2-PSK network on the same channel. iperf3 to a wired host, one
  TCP stream, 20 s per direction: two runs on SAE, one on WPA2. Then
  10 SAE reconnects, each timed until "nmcli con up" returned.

Results in Mbit/s, in boot order. SAE is the WPA3-only network (PMF
required); reconnects are the mean of 10.

  boot  wlanmdsp   firmware-5  SAE down      SAE up        reconnects
  1     c10-00459  stock       12.6, 12.8    24.1, 19.8    10/10, 4.7 s
  1     c10-00459  mfp         237.0, 242.9  243.6, 251.5  10/10, 2.7 s
  2     01387      stock       13.7, 14.0    20.4, 20.4    10/10, 5.1 s
  2     01387      mfp         250.0, 242.7  248.8, 248.5  10/10, 2.3 s
  3     c10-00459  stock       14.5, 12.8    25.4, 19.7    10/10, 4.7 s
  3     c10-00459  mfp         242.6, 243.3  251.0, 256.7  10/10, 2.3 s

WPA2-PSK was 236-256 Mbit/s in every row, both directions. No
"firmware crashed" and no WARNING in any row. dmesg had "status=30" 9
times in each stock-file row and none in the mfp-file rows. After the
rebind to the mfp file the regulatory domain was global 98 (phy US
where I checked) instead of country JP; WPA2 was in the same range in
both states.

So on this device the bit works with 01387 as it does with c10-00459.

Tawheed, thank you for testing the same file on SC8180X with
WLAN.HL.3.2.0.c8, and for the Tested-by [3]. With that, the file with
the bit has run on 01387, c10-00459 and HL.3.2.0.c8.

Loic, Jeff: is this enough for the shared hw1.0 firmware-5.bin, or
would you rather see a result from a db845c or an axolotl first?

[1] https://lists.infradead.org/pipermail/ath10k/2026-November/017445.html
[2] https://lists.infradead.org/pipermail/ath10k/2026-November/017446.html
[3] https://lists.infradead.org/pipermail/ath10k/2026-December/017643.html

I worked this out with Claude (AI), and AI helped me write the English.
I did the device tests myself.

Thanks,
Shunsuke Nagashima

