Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FA4606A31D
	for <ath10k@archiver.kernel.org>; Thu, 10 Dec 2026 06:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qC7+dWFf;
	dkim=pass (2048-bit key) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=A+SBvmH7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gpwz8qqO1BYVqwXplQ9m48UwOJ70UxkWVEVCX8vwngY=; b=qC7+dWFfEf35JWV9CpxZ2Is62X
	3tTDcemHxZGPGeiL9ai7ugOTkVSYTBWPBARKGBhIO0yQ+1WbqLdAs/LhLKdbAjxF81CjzheV46o1x
	3DdNuijXgBYWgasJVHqwzOe2h/sLV/wk/OFkwGbpTA3oGoQh5fAGlER2SxXy1ljqQ71//AtB40VD0
	A99kHxEUaxt0cEWkhGEqSMVyvnoUkQWEeD4eygbig6jgjSYTunIqlzih8hg+uMJ3AHOzi/y+9YRZr
	Q6wbXhEBu+BT4p2EFIh5Rd4E555C+xVwY5bGJf0nvomq6p0btA72DSO+9TpeXCRbxO6YYpEVwhfuc
	tOsu8ZJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXy3-0000000E0Br-29YY;
	Thu, 10 Dec 2026 06:49:27 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXy1-0000000E0BW-239Y
	for ath10k@lists.infradead.org;
	Thu, 10 Dec 2026 06:49:26 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so2366132a12.0
        for <ath10k@lists.infradead.org>; Wed, 09 Dec 2026 22:49:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796885362; cv=none;
        d=google.com; s=arc-20260327;
        b=nzkeNwtk82gdhuGlpoLdzEu/oWnVBl3mVXgKRAYf6tg+Odb0VOHQqNnl1Z53XRiOEk
         X+hClKP5Hqn93DWWsnalUmOvSi7Hm5nkRjw+jubFHekOl9HtPwD5WNCG0SafEXO6VNOd
         8cfZc86zE+8q1GGPHi7/Wpatn4zQ6XT8uE22zuV6RBmqjj7AoSc261e4VHrbeC4nJkPh
         /btFWieUa3Mie4RIoCg/HEO5aVHpyy+G440sbSKnups21VC0OG6HgMcDaz4ughEx2LQg
         HFOCI7BgdNc2ZuZLNyWpqoZ4znsce4drxEZjmXL2xlg1Zy1vOgcGD7KsPTzlNEzFlBu2
         3gRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Gpwz8qqO1BYVqwXplQ9m48UwOJ70UxkWVEVCX8vwngY=;
        fh=j2yU3VF10l9HMuziMGdHxfL+M3NUaTt4WzF1fR2xgM4=;
        b=ORkcwmzXVNZqdHvz/OQyoL7AwtnSjOd36B7Dfb2ZPtzo1Rxh4Q2JtRl2ac6Q7AL783
         k1ICtYcofU14u7Gd+b/nOl4fYhZPqtx++i0MXuYYj9nYS1/NfbldF0PxD82fDE3Mt62G
         WAqQA9aXM3nHivG8xApT5uE1LLSJqbP+0CnuuJxXt31odQhSMM/raf+0QuJyFm+V5E+v
         RX+JvsFX506T/6LWDDDRbqh1Et/lHf6adc6M05go5mfQsggNGN3PWVS8bbk+EHMKNyPf
         U1pXSo3HGsi/YW/6JKPQFbI5amz6uCBo/0MP+uHlSHesT9pMSq/XZA9jppWa5i1cQcGh
         vAfA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796885362; x=1797490162; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gpwz8qqO1BYVqwXplQ9m48UwOJ70UxkWVEVCX8vwngY=;
        b=A+SBvmH7ajs3MYb+oOAHzIe8RJxKPNX9zDuwBSyUAFex0wtVWKGyw8WoaGlgGo9JFL
         UBjmkzSjCDT/p6ZgCPwfvqXIesJR8pC6Wg8OC7GYjK2Oyora/IJ4BM+WPTdVeONahSKZ
         IBPhxpjW7RrFCT/4SzsOiEQg9MiHdPccPfO7eRPN3SyZAXyt0oNysu9Els0dAodQi+Tw
         L/rV/5rX/wsD2+mgT/gcEgfrSH5mys6BMullEL3Nus0gzVK8Btc63y80AniylyrgVHC+
         9R/pVgXwmA+jKddJul74bXfls8a/m1sNnd3dvFyeF+k5K4iOIGuxLi4/twArQOMHP9gh
         ZY0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885362; x=1797490162;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gpwz8qqO1BYVqwXplQ9m48UwOJ70UxkWVEVCX8vwngY=;
        b=UUIStLrWEapu7BCqkBwuh2ae2yxUprFwaEXDVO3UQT2Z+XZae1Z5EIEBLmxxXLCFPY
         Stp4fpAMnCClN1aGNX9rz/ZW2kcq1QQZJdX93Nz/nMVkT1fsibncyoDE3BJSAd+GqzWT
         CikCppy9Y6wMwOcRZn1rc9mniFZIhfwCnzHO0CYIEgsqB2Blo0DydB9RbJhf5m6fux1B
         481RLxi8HUhypv2xy4tJKpYw8VkPSUo6bpnBztnNl5L79T43hh6UarSIP8hc9R9HMwxK
         dEUOf5zVSP8X3tG+rlRDh9MpgCPgaGqnBun5+LgaakrM/WT1mLyTvLEDAlJa0ExJmA/k
         ouyg==
X-Forwarded-Encrypted: i=1; AL+hErHsB9O3KHDOYtZZ75DCSB0FVG+8Fd792deQfy84GZ6YqcDtQrig8BpRu2dbfeowqUdiXhyXTRw=@lists.infradead.org
X-Gm-Message-State: AB4q+uGXKOfjlTtNad26KpfZXa0kLrOT/aYJS5+tSWJgWYOp1sIzaida
	KlRJkMh+nFFQr93ddl1AX/Q5UhjWeINub9q3i0IdXL+ZP4Ovx1LUGgyuUArIYfAcgBj142TPVfI
	gxl7WG/sWfcwtwvADr8fGNfwpV6pxP7X1m13lqlgx
X-Gm-Gg: AZFdTZfrakB0dFrV6R/RJQm04t2vs9UXrs1XgolWMyojLtCKukEZP19YWF/flB1T8+g
	ZJL5uqqTkM3HmVL0hVkngthMq99bd3UV3YnY0V2VPl6wyTUCo3IIBUMGbxfUUHB+rReISYE8EwK
	rkRmOSeYt9HYFhfj1nBRiaUjXUL6DrO+wje3x1oKDYWhkQGR73O9pxbmVppmhmtirruhZyaYhUk
	t55GsX2IQGFXUu4pC+RDMQkZeWrPDjTtglPAx4wFulnRJ+5MDsmuskrh8SPBGXM6uxpFu9fEZy3
	0RVV8Ef4DVtytbRcFiwHZZV53osBG96pdzBPOT6/ccDK+evCGRcnsw8YoGQtqRc3u1P3kCeMbsL
	M5iw3Kl2XsZEuNU9VvjhW3hFSmJ07jcOtlQhqAD4SwxhtyuqjbRqe+jlzTMj/1ID+ra0hAzXis2
	YcFALOjEXx/2VAEuELkUM/YwwaF6557e/Z/yVr2Uo0CEO+zy4I1Xt/Lgq+7sASRM2OILxqqiOpT
	Tg=
X-Received: by 2002:a05:6402:2788:b0:6bb:db98:d973 with SMTP id
 4fb4d7f45d1cf-6be65e16e77mr3303822a12.22.1796885362343; Wed, 09 Dec 2026
 22:49:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-ath10k-series-v1-send-v2-0-839018ad2a94@nagashi.ma>
In-Reply-To: <20261209-ath10k-series-v1-send-v2-0-839018ad2a94@nagashi.ma>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Thu, 10 Dec 2026 15:48:54 +0900
X-Gm-Features: Aa3M54q0cRUKWqdnLXaUVLRB23b513BojLrkzyx_rokIf29WbFiC2qQKLIqPHWo
Message-ID: <CACB3TCJDp1N9ZV20go_2LpJmmJ9FHbGRgAPw-kixC3GrpCY6nQ@mail.gmail.com>
Subject: Re: [PATCH ath-next v2 0/2] wifi: ath10k: WCN3990 station fixes for
 failed connections
To: Jeff Johnson <jjohnson@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
	linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	James Prestwood <prestwoj@gmail.com>, "Conn O'Griofa" <connogriofa@gmail.com>, 
	Tawheed Makhdoomi <_@tawheed.cc>, Michael Auer <mick@yoxcu.de>, Fabricio Akio <fabricioakio@gmail.com>, 
	Orel Fichman <orelmz@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_224925_558211_8EE9C863 
X-CRM114-Status: GOOD (  13.22  )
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

In the cover letter I wrote:
> v2 has not run on a device: it is rebased on current ath-next and only
> build-tested.

v2 has now run on a comma four (10 December). I saw no regression.
The run did not reach patch 1's path, and it does not show patch 2's
effect on the ~20 s hold. Details below.

Setup:
- Kernel: vamOS LD-7.2 (7.2.0-vamos-7626c37), that is Linux v7.2
  (8d3ae59288f1) plus the 29 patches in vamOS's kernel/patches. Three
  of them touch ath10k: the MAC address, in-order rx A-MSDU and
  SET_KEY wait patches named in the cover letter. On top, backported
  to 7.2: ath-next 0517d60096ee, then v2 1/2 and 2/2, all three
  without fuzz. CONFIG_ATH10K_DEBUG and CONFIG_ATH10K_DEBUGFS on,
  debug_mask 0x12. v1 1/3 (PMF peer flag) is not in it.
- For comparison, the released LD-7.2 kernel the same day: the same
  base and patches, without 0517d60096ee, v2 and the debug options.
- comma four (SDM845, WCN3990 hw1.0) with its own board data and its
  own wlanmdsp (WLAN.HL.2.0.c10-00459), and the stock hw1.0
  firmware-5.bin. Where noted, the same file with mfp-support (md5sum
  7218bcced78fedb354472ea6c6510539), loaded by unbind/bind.
- AP: WPA3 only (SAE, MFP required), 5 GHz (channel 44 when checked
  earlier that day). The WPA2 runs used a WPA2-PSK network.
- The v2 boot started with country JP. After the first unbind/bind the
  global country was 98 ("iw reg set JP" did not change it). On the
  released kernel that morning, WPA2 throughput was 239-256 Mbit/s
  both with JP and with 98.

Results on v2:
- Reconnect loop (connect, ping, disconnect), time for "nmcli con up"
  to return: SAE 100 of 100, mean 4644 ms (1890-10420); WPA2 50 of
  50, mean 1917 ms (750-4570).
- Wrong SAE password (time until "nmcli con up" failed), and link
  taken down for 1 s during authentication (time of the next
  connect). One run each, v2 vs the released kernel:
    stock firmware-5.bin:  25.82 vs 25.93 s;  6.12 vs 6.23 s
    with mfp-support:      25.60 vs 25.37 s;  4.85 vs 4.85 s
- WARNING, call trace, "firmware crashed", hw restart and invalid
  msdu_id: all 0 after the loop. WARNING, call trace and "firmware
  crashed" were also 0 at the earlier checks (after boot, after the
  wrong-password and link-down runs).
- 0517d60096ee: in all 180 disassociations, a "set param 45" (TXBF)
  line came before WMI_VDEV_DOWN. One disconnect traced by hand: set
  param 45 value 0x0, vdev down, vdev stop.
- Patch 2: "down (never up)" was logged 10 times, with no "firmware
  crashed" in the boot.
- Patch 1: "skip down (not up)" was logged 0 times. That path runs
  only when mac80211 replays the station state on a hardware restart
  with a connection attempt pending. No restart happened.

What this does not show: the ~20 s Auth hold that patch 2 targets did
not appear on this AP, on either kernel. The runs above set a cloned
MAC, so NetworkManager re-creates the vdev on each connect; they are a
regression check only. A test that keeps the vdev (connect,
disconnect, start a reconnect, stop it after 6 s, then reconnect at
once and time it) gave few valid runs, because the attempt meant to
fail often connected: 3 of 8 on v2 (2.26-2.29 s) and 1 of 8 on the
released kernel (2.31 s), none with a hold. On v2 "down (never up)"
did not increase during this test. So I have no before/after numbers
for patch 2 yet.

I worked this out with Claude (AI), and AI helped me write the English.
I did the device tests myself.

Thanks,
Shunsuke Nagashima

