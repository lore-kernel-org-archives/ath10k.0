Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D30606A31A
	for <ath10k@archiver.kernel.org>; Sun, 27 Dec 2026 13:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qfx3HqX8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3yJfhT9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IwyiFv01rfQBII2IqdE001voDTPjJniMDqIyIx2Tx+c=; b=Qfx3HqX80SE3hl
	cP5cZWLIvgyZVWkCYWPsPTuWq5mx8yC+XvkHurctpYpGK96+9nkVY9L1D+0klmdQLDaly9GpKzjom
	VkX2jueu6JtzM5uX+HYH1mIX4PjkcHE/heHGKrhYXqf42B8s4a+XjHu/fg5QaIh5Ij27slChT65Yz
	OVjN2FdBOU1Muki/BDOSO+dPIr7x85zW/SzV0ldkWmdX2ZmnLbhaeF/I9T307QAOiHWjghKCf2NTd
	syBplJ+y/cs2IA/tma+EImEfCOJ+ZDq3NbO+WUKN2rYzxCG8xppfTNKLdxbSyk5U89gc9/MEfgX5D
	4OhxJJu+pBkO828Xe7uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhoED-00000000ftz-1eRc;
	Sun, 27 Dec 2026 13:24:01 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhoE8-00000000ftU-46Qg
	for ath10k@lists.infradead.org;
	Sun, 27 Dec 2026 13:23:59 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso4419444a12.2
        for <ath10k@lists.infradead.org>; Sun, 27 Dec 2026 05:23:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798377835; cv=none;
        d=google.com; s=arc-20260327;
        b=PrkLrEWcpw59dWF5xm2yVxUuGdBOvueMcWRN5j0EIE03cL7ungZuRXeWb7HHTIgYT+
         oeTpIWP6BM5ivTePrnqXD3LGJ57vqNqUdp3dHJCeg0pbJkd2z6ZYXkPSavl64S0Elt6y
         WxZ+dUXRWIFerL1qxZMWD/RwUfiq7ZsXw0/Oled1FDoWnlOwh28SqZUGAkTYCo4xu2cz
         st06itbR57w3+Bxrx/ihI+pvz0asqxBC9CeV5DzS6uwfzsD4BafOuQMytjOQ4WnciU2m
         Lq6lC77B6YnptTm0es8X+Ozdm9uAWcU0C8jAxwqVV51vqWcv7VAL+TFfTLf5Iv+fwvo8
         Da2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IwyiFv01rfQBII2IqdE001voDTPjJniMDqIyIx2Tx+c=;
        fh=vtKmbIOrHIA/+ierwmDtynOf6MzI8yLykVXkeHq1JK8=;
        b=YpIXl5DhotAuyN7bAJEQ6fMSTWQO3nIXqUGPy2kJt31KncbW7uMMOaA+jU7XGE59mK
         Q8V612+8/JcFV8U3HOJqzWalxhD5D1RAlN6Al2wOXWDKef/qLmfsebrGFoHGx+F1u+I/
         3l2pZQ/UE9OVJqzIpQnSV1xM8avlerH0aVdVWUdcyqo2kuhrc1++JkDh3j+sBsU+dZ5R
         PPns3FyaPO37PCPeqFTxIQQGDTzbVXtNqgz9YL2yYJD2BFRcYlb5hOnTaGf01w1f/ed/
         PEC6HXOMRUOgmHWVButBCIswHT5FD//S28aJInTuSxZNoefIqVp8xPV/TpypOaxCdXP7
         dHEA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377835; x=1798982635; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IwyiFv01rfQBII2IqdE001voDTPjJniMDqIyIx2Tx+c=;
        b=j3yJfhT9axollnKs3Dj1wAhTQ8G8SOUqCAj+Vg6CAPiY6UdZaVUmLOpGMezQEuCWhZ
         8WloPisGq/+k60UukHs90e0fdh0yN7B3b/IbCqfoQ9peaIXXAKiwpOHWLMwxzD/Qz/Hu
         76qv4YVEmTSZszC2FwLs3t/k+fIsoyQjx6LKNvG860jW0IXXxXgQ/Gc7boZFMvu1f9Qw
         Uk3ED+ZMIrH6fbz0SjMLBlNwgY/GmMZOHgAxzc3n6HGAhLtNRBSyGu7m9N3IzOF1ZyZZ
         6mTVmkSd7Is2xigDYg5XeiJtYKW5As8Tr8RDJixzm92DjgKRXFl1r2Szu1k35uuvzq9R
         zsZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377835; x=1798982635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwyiFv01rfQBII2IqdE001voDTPjJniMDqIyIx2Tx+c=;
        b=mgYIJzoeH9PHpGeFbmvfDFtf4px1Ppuc3u7nspltzlZM6PneczbpBsMRucW7SM2nNa
         SOgs3dEhnX6FHGFl95OawFUrGN2q5A7Z7xe7/2UYXxwPajvmnhi05gns/GfXJwEI5HTU
         R327YmPrcE8mnlw0L05uDHJ5vO5Vj6ad88wo7BhIcursv0I/y3FpPuLZrclAtMQBZCyG
         h4I39+JZ+PV57iAV6KoxHKwkF3f8WDkgTEmCHgWuzAUqoXTbBt90fmqSWxhhMtJdvAym
         vCMbAG0Bff/DgjldvSvvZqBr5lk/nL1C/4r0NqOm5dNwawm3svae7mNxzOXg9hwHz+ux
         T3Ig==
X-Forwarded-Encrypted: i=1; AL+hErGhqQCR/TK7K2CpTVKtc98f8XKGv7jzhdfVlP5j5g3xF0jLRlz9PGJJVClWpBkWbIuMln3FPE8=@lists.infradead.org
X-Gm-Message-State: AB4q+uHwwOGUdPXu3pkIw3DFYShlqvoNjhajBSPd4r/2fvZ4FsF1LcTs
	2D1Clg01PtYh1H0V7mDktmk35mE17EcN6Q2Wkgn1/eWNjBMSgOxTzhcXWACly+dFTH8lIib6XOj
	D4VHMciWf8G+4VgYHa8NKsQVd15WL6S8=
X-Gm-Gg: AZFdTZdlVp0DTIEalI+mIJ+BleGhFkzX0zEObX/zQjIEqWKWKMrR/Qpr+b9BY+6s6xb
	eGhT4zGujyrDMIH7LSym23BpBLGlgHPQR9Bhh7pbqce66CsHwujHD03152k6/81bQdcUamAudHi
	FfbRmwly0Sk9vVguXpQmOk5N7cLLla9YDZ1J2TzGXiXM7bRHa6Aco2f6/yBCBPSpZ6FURnV568a
	K3sd4KlrzEUMETrletti8sOZvJqDfuwD7g3qVQdsVBXnkGiGRKbLlHZMFIBIhqWDgWmPlfvu1fA
	sZYqqzw0+Kyhdfz4hnbDkjFz1aVj3Vhm0U1xU751S5KgKZICqC62EmQoOUNfgCGCO4DWR+wAHE2
	Y8ut6JbIQsW9BACaChULBCayNPVw3yHSs9GfGT15q/VIVaPbLq30HX4Iwks4rxBOVqcR7fm0Rpc
	jhH/BM+xd8IqsBInWl+v1UVmdMhOsLADvjqqHVXw==
X-Received: by 2002:a05:6402:5d1:b0:6c8:6d97:e61a with SMTP id
 4fb4d7f45d1cf-6d2ff5e55ebmr8346197a12.8.1798377834393; Sun, 27 Dec 2026
 05:23:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CALmxZEMKtR-A467EU2dzYODt7hkij4Sd2t0Z8En=LsJZFsoedQ@mail.gmail.com>
 <dd1a9dde-7af9-43db-ba1d-c87a981a2fb9@oss.qualcomm.com>
In-Reply-To: <dd1a9dde-7af9-43db-ba1d-c87a981a2fb9@oss.qualcomm.com>
From: Tom Janssens <herrwaldo@gmail.com>
Date: Sun, 27 Dec 2026 14:23:43 +0100
X-Gm-Features: Aa3M54rgX5WnDT-UssrDskuOxS2QnSv_L42fplm4c_taDob7JFZFhPC_mVPt3aY
Message-ID: <CAAsBusPes+No-xcjXW-7N+zQkhrLJc5AUHtix6ya7Rp=i9eaVQ@mail.gmail.com>
Subject: Re: ath10k: QCA6174 hw3.2 DMAR write fault on RX of 802.11k Beacon
 Request (fw WLAN.RM.4.4.1-00309)
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: =?UTF-8?Q?=C5=81ukasz_Budzynowski?= <lbudzynowski@gmail.com>, 
	ath10k@lists.infradead.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_052357_464279_A8D62B22 
X-CRM114-Status: GOOD (  34.71  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kang, =C5=81ukasz, all,

Thanks for the replies. Your mails and Linus' hw_restart_disconnect
patch got me testing this again. Short version:

 1. My first mail was wrong: the fault is not on RX of the Beacon
    Request. It is Kang's TX case.
 2. The fault is not harmless. The firmware writes its own PN into
    protected management frames built by the host. The IOMMU blocks
    that write, the frame goes out with mac80211's (much lower) PN,
    and the AP drops it as a replay. Kang's DMA_BIDIRECTIONAL change
    should fix both.
 3. After a firmware restart, the firmware numbers protected
    management frames from PN 1 again, so the AP drops them all until
    a reconnect. That supports the disconnect approach.
 4. The firmware crashes themselves are a separate problem.

Setup: Dell XPS 13 9380, Killer 1435 =3D QCA6174 hw3.2 (168c:003e,
subsystem 1a56:143a, soldered), Ubuntu 26.04, kernel 7.0.0-48-generic,
IOMMU on (Intel VT-d, DMA-FQ), firmware WLAN.RM.4.4.1-00309. AP:
OpenWrt 25.12 (mt76, hostapd 2025.08), PMF (sae-mixed), and the DAWN
steering daemon, which makes hostapd send 802.11k Beacon Requests.


1) Correction to my first mail

In September each Beacon Request (every 20 s) seemed to cause a
fault. On the current kernel that pattern is gone. The requests
arrive and decrypt fine, but DAWN asks for a 0 TU measurement, which
wpa_supplicant silently ignores ("Beacon request: Duration is 0"), so
the laptop sends nothing back, and there is no fault. The old logs
are gone, so I can't recheck September.


2) The fault: host-built protected frames lose their PN

Two ways to trigger it, both seen in ath10k traces:

 - A protected Deauthentication on reconnect (FC c0 40, 42 bytes):
   the DMAR fault follows 1.6 ms later.
 - With DAWN in table mode, wpa_supplicant answers every Beacon
   Request with a Radio Measurement Report, and every report TX gives
   one fault:

     DMAR: [DMA Write NO_PASID] Request device [02:00.0] fault addr
     0xfed0b000 [fault reason 0x05] PTE Write access is not set

   That is 60 faults/hour, steady. None of these reports reached
   hostapd (1278 requests, 0 reports in ~20 hours).

To see what the firmware writes, I mapped protected management TX
frames DMA_BIDIRECTIONAL (test patch, same direction as Kang's fix)
and compared each frame with a copy after TX completion. The firmware
replaces the PN in the CCMP header with its own counter; nothing else
changes:

     len 419: PN 1 -> 968
     len 421: PN 2 -> 1045
     len 419: PN 3 -> 2240
     len 42 (deauth): PN 36 -> 43889

With that mapping there were no faults, and the AP accepted every
report. On the stock DMA_TO_DEVICE mapping the write is blocked, the
frame keeps mac80211's PN, and the AP drops it as a replay. Starting
mac80211's PN at 2^40 (another test patch) also got the reports
through.

So with the IOMMU on, host-built protected management frames from
this card are lost: shown for the reports; SA Query and BSS
Transition responses take the same path (not tested). This matches
the 1-3 changed bytes in =C5=81ukasz's bounce-page logs.

Kang, I'll test your patch when it's posted and send a Tested-by.


3) After a firmware restart

After each restart the link stays up but upload drops to ~20 Mbit/s,
and EF-marked traffic (sometimes AF21 too) is lost, until the next
reconnect. On a fresh connection EF works fine, so this is part of
the post-restart state.

With the test patch I can see why a reconnect is needed: after a
restart the firmware numbers protected management frames from PN 1
again, even when the driver reinstalls the key with a higher key_tsc.
DELBAs I sent from the driver right after recovery went out with PN
1..8 and were dropped by the AP as replays. So cleaning up from the
driver can't work; a disconnect is needed, which is what
hw_restart_disconnect does.


4) The firmware crashes (separate problem)

About 5 restarts a day ("firmware crashed!" or "wmi command 90113
timeout, restarting hardware"). What I know so far:

 - Not the DMAR fault: only 21 of 283 crashes came within 2 s of one.
 - Not the firmware version: 00157 (what Ubuntu 22.04 shipped) gave
   the same rate over 35 hours (5.4/day vs ~5.2/day on 00309).
 - They happen when the link is quiet: 70 of 71 restarts in a week
   followed 10 minutes with under 20 MB of traffic. Power save and
   ASPM L1.1/L1.2 are on; I'll test with each off.
 - Traces of three restarts: the chip stops all output at once (WMI
   events, RX, TX completions), with no WMI command or management
   frame from the host in the 3 s before. The 90113 timeout is just
   NetworkManager's stats poll (every 6 s) noticing the hang.
 - The rate jumped on 2026-11-12, the first day on kernel 7.0.0-43
   (crashes per boot: -34..-42 0-8, -43 16-26, -48 0-25), but the
   AP's DAWN package was updated the same night, so I can't pin it
   on the kernel yet.

I have traces, kernel/AP/wpa_supplicant logs and the test patches for
all of this, and can share them (anonymised) if useful.

Regards,
Tom

On Mon, Dec 21, 2026 at 12:45=E2=80=AFPM Kang Yang <kang.yang@oss.qualcomm.=
com> wrote:
>
>
>
> On 12/20/2026 11:09 PM, =C5=81ukasz Budzynowski wrote:
> > Thank you for documenting this issue.
> >
> > We investigated similar Intel IOMMU DMA write faults affecting the
> > QCA6174 hw3.2 on Ubuntu 26.10, kernel 7.3.0-15 (firmware
> > WLAN.RM.4.4.1-00309-).
> >
> > Our experiments identified a correlation between these faults and
> > protected outgoing HTT management frame transmission. We developed an
> > experimental workaround using isolated, bidirectionally mapped DMA
> > buffers.
> >
> > Repeated reconnection tests and subsequent operation (over three hours
> > of current-boot filtered logs on the same laptop) showed no matching
> > DMAR faults, while WPA3, PMF and IOMMU protection remained enabled.
> > One peer-stats timeout was recorded at startup.
> >
> > We have published the patch, diagnostic experiments, reproducible
> > build instructions, performance measurements and rollback procedures:
> > https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/tree/999e9d08381=
9976c85dde390cfae199e08db1a88
> >
> > Detailed evidence:
> > https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/blob/999e9d08381=
9976c85dde390cfae199e08db1a88/evidence/followup-review.md
> >
> > Independent CI confirmed successful compilation and on-disk rollback
> > in a container, not hardware. This is a local experimental workaround,
> > not a proposed production fix. We have not established that the
> > trigger or underlying cause is identical to either earlier report, nor
> > that DMA quiescence is guaranteed during reset failure.
> >
> > This follow-up relates to both reports:
> > - James Prestwood, "DMA write/fault when 802.11w is enabled" (23 May
> > 2025): https://www.mail-archive.com/ath10k@lists.infradead.org/msg17088=
.html
> > - Tom Janssens, "ath10k: QCA6174 hw3.2 DMAR write fault on RX of
> > 802.11k Beacon Request (fw WLAN.RM.4.4.1-00309)" (22 September 2026):
> > https://lore-kernel.gnuweeb.org/linux-wireless/CAAsBusP02gPx6=3Di6rYqGr=
71xkUuCzpkG9ujE=3DDfuG2Y9qmPfXQ@mail.gmail.com/
> >
> > Further hardware validation and maintainer feedback would be greatly
> > appreciated.
> >
>
>
> Hi =C5=81ukasz,
>
> Thanks for the reproduction and evidence =E2=80=94 useful independent cor=
roboration.
>
> I'm sending a fix to the ath10k list with a different approach: map the
> skb DMA_BIDIRECTIONAL in the PMF-protected mgmt TX paths, instead of a
> bounce page. It fixes the IOMMU permission directly, covers all three TX
> paths, and has no per-frame alloc/memcpy. Verified on QCA6174 hw3.2 +
> AMD-Vi: 5/5 faults without the fix, 0/5 with it.
>
> Janssens' RX Beacon Request case isn't covered =E2=80=94 RX is already
> FROM_DEVICE (writable), likely a different root cause(Don't have the
> log, just a simple analysis).
>
>
> > Best regards,
> > =C5=81ukasz Budzynowski & Athena (AI-assisted research)
>

