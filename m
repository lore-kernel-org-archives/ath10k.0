Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D4A606A31A
	for <ath10k@archiver.kernel.org>; Sun, 27 Dec 2026 13:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AvGAQWbz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xx8OJ9cl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:References:In-Reply-To:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KNC1Pp9Gn7n8diH2EPWG7Aui5ObCKQPn6OZtWJ1CpEI=; b=AvGAQWbze3/v6B
	n3EA3RKXX9DWxBa3UeRcvtFKfcDtyKtUlzW3SuYe3IdQ1fgEiRFJiuboeF30tvUjHwUVb/wHeW+Ei
	Uke5Xe3MaZgVyMfT6SqhMZgtx9ezOuEToy8ii1eod02dHtXnbE+ebKdVwnpbfmhnggKADB1CYpZbS
	OmVj9Z2JEnxArNjuskuzCUnS8762yI5uT3SFRyfkA5/RKCpD8BB0/Wzna6X1t3YfH2TgbPx3y0unG
	+0jS/y7DrskqqxNdJZcWGjolGFLTMLbCsRZZUWkje/VCVBFLGnFpkp72iTI7LLm/gxjIlnvo10lKt
	vmOAMRgWAcffmjEkkFUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhoMd-00000000gQN-2opt;
	Sun, 27 Dec 2026 13:32:43 +0000
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhoMY-00000000gPy-47Tk
	for ath10k@lists.infradead.org;
	Sun, 27 Dec 2026 13:32:40 +0000
Received: by mail-qv1-xf2d.google.com with SMTP id 6a1803df08f44-92679414c12so6488316d6.1
        for <ath10k@lists.infradead.org>; Sun, 27 Dec 2026 05:32:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798378357; cv=none;
        d=google.com; s=arc-20260327;
        b=YanfuuF0qdINulVONkn7PdOmzMQrkPBlqjdJwC9dGoP5A9v4cfe1lOEBE+O1YGYQsW
         7dstalDhrC8vQ1F/mwCMAon88or/UquHdvRFTMd2lN8w3q7CVdU7cAudThdi7NpJKWPG
         5hxETelT7Kr+I/K0wFfDdCS3+eUnXJhZjl/pwKQEASfJjf/Xrn0WYWzoe7jcJTFQnhhP
         pwlmQcPIqgXYlF7yEtsrRX+E88y4JD5pMlps8MviK7VVR8amLDb4ha2RkTNVSThA7TXy
         oJWvS9vjKdl+7EX7c+m1YjRsjK1sYlrbnn9suISMF9pPGS87UwuAfdAvPmOG/uefGS/A
         q26A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=KNC1Pp9Gn7n8diH2EPWG7Aui5ObCKQPn6OZtWJ1CpEI=;
        fh=Aqz9r56o/mfV045QFynZyn7rfEMw35FiBUAdgb2D1bM=;
        b=Wh/htNh6veFd09quHKdngBjHdS5dv958dGJjA+AwKWCBIIs3RSgv1CoxXml4BTteQc
         1W26hBGGy6gd/g/ZotA1aG5Mmv3hRE4C6J6EkS6G/Dp0sFzRHi49FnR5xsH3sMn1LiVf
         Dg5Gyl9Yyp+DW3fNxfJdkXUH9MWd3erncD/C3ei1EC9sL9JyoVU8CjD4wlaG/n14GKGS
         4TmdnZxR2hYxLtBRJynlbD/dBQaffeYPyC/by8MHzchGZCi+OZSF04nEqwkSspK7lvF8
         Xaah3FNchkGS3OgLPCy9wu0ZLKUP0KKZF/ahK3lscSVa4V/pCAnk0JMVVn4yZJ/ZsCyo
         2JyA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798378357; x=1798983157; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KNC1Pp9Gn7n8diH2EPWG7Aui5ObCKQPn6OZtWJ1CpEI=;
        b=Xx8OJ9clIQRedjbrJYZow1TblkcNE+BSZPdlGflx4Z8244JmGG6fHtkPx0pll3ESnO
         F6OHqZr4+Gqy4BRDMfQZzvnnvU/TJAkO3aYs4NaVOEyYdZH072XF7Vu+TGy6GPg4FRCy
         /10tByskG7hb6rWDUTNKd5lHFJ5dMlZiouyrgOD5Tm+0K3z0Sfb1ykD2oBsml1KK6FCT
         WBVAvU5jj3IClBMGx4YAOa2kj2j+QEF9/jwZenpoNRewkCURIlIGFwacSphMBqz6ImNH
         PPe1VhjuiqDopXkvDe00gM3oN/2fu0K0trJPnUdV/VMRt7HT1+zc3QDxypAMXGyzF6kn
         7CjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798378357; x=1798983157;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KNC1Pp9Gn7n8diH2EPWG7Aui5ObCKQPn6OZtWJ1CpEI=;
        b=ebxC2Em1HARNxKBzaaFJ/ELG0D2IwtZJTdfP1yaaQc4ZgiuMWEwgJEfjY3ucDX9y7H
         NflhJkcvyFAtEgioVp5VYy5atJgn3lPdW3JsuorP+dKJ4NEdF+dRVo6KzmkE08CpSFF4
         xoG/ElCfhGhehCypO8gZWxLao2FoGTARl4c6eK1oNRl2LFtIRcy2nIRDXqwhDzN/wT4Y
         44cj2uMdIG6vaHLENeZqVw22ESvl2pY+jYVDdggY90oQcGC87eNVqLaKIGxpgnqWl2os
         tpEH1LK3bvr6R2OB8oT1PuAfmQUOnuwFS9+YjLK87hb3CdOzmH6lxbLzu37i6+JleYbY
         JqbQ==
X-Forwarded-Encrypted: i=1; AL+hErGYtnCDu9ZEFk+Fo6eDzrQLuWoflTjQR7YnKOCsgehNq1UWoHOKGsAhuoAh463ufaIJSKzsM+I=@lists.infradead.org
X-Gm-Message-State: AB4q+uFUwjI28VDNU9HK6uGTO0d/z7l5yxX5HaauScV7sxDY7tNtq6E+
	f9OpKHY78zdLb6t9MxMNJGz4k7jkoLd5L4q3xEzmDS5g9q2khoCwboztyXsqu4VfDoXi1CyC1SO
	YUxXyCEAzffW1jDlMMKu0DEavNaw7PJj0W1nw
X-Gm-Gg: AZFdTZfjpFe7CSaQnvzMvGtnrz1f4ALa+nUNCJjSD7IgdltzdhI08ZDcDR42ieFIT+F
	sjPHEUBrQhKlFeJyzGr6q6I3asJQkLNM8O4ZhRgHzjlF5jmF7MtiUwLCSa4c865ZlgOr6loZBij
	DeQrGxixL12oV6andYS8QShKwlcpmuU1vn3EefxVLJLeEpcW9o1uM5t+sLwjeF9X98vqvyJsHm7
	oYl7FpEKtVNSbn9hs/E/6tq1DzfsRG5O9tAPHcszZueHgQUVy4p8XZnxDlwzJmOQ6+mYJgW4EOP
	38gV1yILq6OGJAoEs6dF4zATJrhQdEa7fwTrxA/ewTFg+wyzAkIAJEeYdEexdQcFtrQKREGiLNC
	m2hRBLqGD381dUw8xiZWl+249UonBOVN7E5zGml7flh/j9RPqiQSKaqh+Hg==
X-Received: by 2002:a05:6214:3d9f:b0:924:5242:2b58 with SMTP id
 6a1803df08f44-9249fd4f1e2mr307793776d6.58.1798378357013; Sun, 27 Dec 2026
 05:32:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 27 Dec 2026 08:32:36 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAAsBusPes+No-xcjXW-7N+zQkhrLJc5AUHtix6ya7Rp=i9eaVQ@mail.gmail.com>
References: <CALmxZEMKtR-A467EU2dzYODt7hkij4Sd2t0Z8En=LsJZFsoedQ@mail.gmail.com>
 <dd1a9dde-7af9-43db-ba1d-c87a981a2fb9@oss.qualcomm.com> <CAAsBusPes+No-xcjXW-7N+zQkhrLJc5AUHtix6ya7Rp=i9eaVQ@mail.gmail.com>
From: =?UTF-8?Q?=C5=81ukasz_Budzynowski?= <lbudzynowski@gmail.com>
Date: Sun, 27 Dec 2026 08:32:36 -0500
X-Gm-Features: Aa3M54qlPPH0zouCmJRFaeQXrGwD1utLxOtYAEszboKNyT2v4vE_NsLoOgVdoCw
Message-ID: <CALmxZEMRLXMzpUgAYJXvCwCVUiLnkQTfQZtCSYuKk8nWDjQqug@mail.gmail.com>
Subject: Re: ath10k: QCA6174 hw3.2 DMAR write fault on RX of 802.11k Beacon
 Request (fw WLAN.RM.4.4.1-00309)
To: herrwaldo@gmail.com
Cc: kang.yang@oss.qualcomm.com, ath10k@lists.infradead.org, 
	linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_053239_212315_192C8461 
X-CRM114-Status: GOOD (  47.21  )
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

Hi Tom,

Thank you for the detailed follow-up and for revisiting the original
RX diagnosis.

Your TX completion traces are particularly helpful: the firmware
rewriting the CCMP packet number explains the small changes we
observed in our bounce-page experiments. The independent reproduction
on your Intel IOMMU system, together with Kang's AMD-Vi results,
strengthens the case for the DMA_BIDIRECTIONAL fix.

The post-restart PN reset is also a useful finding. It provides
concrete evidence in support of hw_restart_disconnect, while the
firmware crashes remain a separate issue.

We look forward to seeing Kang's patch on the list and the results of
your hardware validation.

Best regards,
=C5=81ukasz Budzynowski & Athena (AI-assisted research)

On Sun, 27 Dec 2026 14:23:43 +0100, Tom Janssens <herrwaldo@gmail.com> wrot=
e:
> Hi Kang, =C5=81ukasz, all,
>
> Thanks for the replies. Your mails and Linus' hw_restart_disconnect
> patch got me testing this again. Short version:
>
>  1. My first mail was wrong: the fault is not on RX of the Beacon
>     Request. It is Kang's TX case.
>  2. The fault is not harmless. The firmware writes its own PN into
>     protected management frames built by the host. The IOMMU blocks
>     that write, the frame goes out with mac80211's (much lower) PN,
>     and the AP drops it as a replay. Kang's DMA_BIDIRECTIONAL change
>     should fix both.
>  3. After a firmware restart, the firmware numbers protected
>     management frames from PN 1 again, so the AP drops them all until
>     a reconnect. That supports the disconnect approach.
>  4. The firmware crashes themselves are a separate problem.
>
> Setup: Dell XPS 13 9380, Killer 1435 =3D QCA6174 hw3.2 (168c:003e,
> subsystem 1a56:143a, soldered), Ubuntu 26.04, kernel 7.0.0-48-generic,
> IOMMU on (Intel VT-d, DMA-FQ), firmware WLAN.RM.4.4.1-00309. AP:
> OpenWrt 25.12 (mt76, hostapd 2025.08), PMF (sae-mixed), and the DAWN
> steering daemon, which makes hostapd send 802.11k Beacon Requests.
>
>
> 1) Correction to my first mail
>
> In September each Beacon Request (every 20 s) seemed to cause a
> fault. On the current kernel that pattern is gone. The requests
> arrive and decrypt fine, but DAWN asks for a 0 TU measurement, which
> wpa_supplicant silently ignores ("Beacon request: Duration is 0"), so
> the laptop sends nothing back, and there is no fault. The old logs
> are gone, so I can't recheck September.
>
>
> 2) The fault: host-built protected frames lose their PN
>
> Two ways to trigger it, both seen in ath10k traces:
>
>  - A protected Deauthentication on reconnect (FC c0 40, 42 bytes):
>    the DMAR fault follows 1.6 ms later.
>  - With DAWN in table mode, wpa_supplicant answers every Beacon
>    Request with a Radio Measurement Report, and every report TX gives
>    one fault:
>
>      DMAR: [DMA Write NO_PASID] Request device [02:00.0] fault addr
>      0xfed0b000 [fault reason 0x05] PTE Write access is not set
>
>    That is 60 faults/hour, steady. None of these reports reached
>    hostapd (1278 requests, 0 reports in ~20 hours).
>
> To see what the firmware writes, I mapped protected management TX
> frames DMA_BIDIRECTIONAL (test patch, same direction as Kang's fix)
> and compared each frame with a copy after TX completion. The firmware
> replaces the PN in the CCMP header with its own counter; nothing else
> changes:
>
>      len 419: PN 1 -> 968
>      len 421: PN 2 -> 1045
>      len 419: PN 3 -> 2240
>      len 42 (deauth): PN 36 -> 43889
>
> With that mapping there were no faults, and the AP accepted every
> report. On the stock DMA_TO_DEVICE mapping the write is blocked, the
> frame keeps mac80211's PN, and the AP drops it as a replay. Starting
> mac80211's PN at 2^40 (another test patch) also got the reports
> through.
>
> So with the IOMMU on, host-built protected management frames from
> this card are lost: shown for the reports; SA Query and BSS
> Transition responses take the same path (not tested). This matches
> the 1-3 changed bytes in =C5=81ukasz's bounce-page logs.
>
> Kang, I'll test your patch when it's posted and send a Tested-by.
>
>
> 3) After a firmware restart
>
> After each restart the link stays up but upload drops to ~20 Mbit/s,
> and EF-marked traffic (sometimes AF21 too) is lost, until the next
> reconnect. On a fresh connection EF works fine, so this is part of
> the post-restart state.
>
> With the test patch I can see why a reconnect is needed: after a
> restart the firmware numbers protected management frames from PN 1
> again, even when the driver reinstalls the key with a higher key_tsc.
> DELBAs I sent from the driver right after recovery went out with PN
> 1..8 and were dropped by the AP as replays. So cleaning up from the
> driver can't work; a disconnect is needed, which is what
> hw_restart_disconnect does.
>
>
> 4) The firmware crashes (separate problem)
>
> About 5 restarts a day ("firmware crashed!" or "wmi command 90113
> timeout, restarting hardware"). What I know so far:
>
>  - Not the DMAR fault: only 21 of 283 crashes came within 2 s of one.
>  - Not the firmware version: 00157 (what Ubuntu 22.04 shipped) gave
>    the same rate over 35 hours (5.4/day vs ~5.2/day on 00309).
>  - They happen when the link is quiet: 70 of 71 restarts in a week
>    followed 10 minutes with under 20 MB of traffic. Power save and
>    ASPM L1.1/L1.2 are on; I'll test with each off.
>  - Traces of three restarts: the chip stops all output at once (WMI
>    events, RX, TX completions), with no WMI command or management
>    frame from the host in the 3 s before. The 90113 timeout is just
>    NetworkManager's stats poll (every 6 s) noticing the hang.
>  - The rate jumped on 2026-11-12, the first day on kernel 7.0.0-43
>    (crashes per boot: -34..-42 0-8, -43 16-26, -48 0-25), but the
>    AP's DAWN package was updated the same night, so I can't pin it
>    on the kernel yet.
>
> I have traces, kernel/AP/wpa_supplicant logs and the test patches for
> all of this, and can share them (anonymised) if useful.
>
> Regards,
> Tom
>
> On Mon, Dec 21, 2026 at 12:45=E2=80=AFPM Kang Yang <kang.yang@oss.qualcom=
m.com> wrote:
> >
> >
> >
> > On 12/20/2026 11:09 PM, =C5=81ukasz Budzynowski wrote:
> > > Thank you for documenting this issue.
> > >
> > > We investigated similar Intel IOMMU DMA write faults affecting the
> > > QCA6174 hw3.2 on Ubuntu 26.10, kernel 7.3.0-15 (firmware
> > > WLAN.RM.4.4.1-00309-).
> > >
> > > Our experiments identified a correlation between these faults and
> > > protected outgoing HTT management frame transmission. We developed an
> > > experimental workaround using isolated, bidirectionally mapped DMA
> > > buffers.
> > >
> > > Repeated reconnection tests and subsequent operation (over three hour=
s
> > > of current-boot filtered logs on the same laptop) showed no matching
> > > DMAR faults, while WPA3, PMF and IOMMU protection remained enabled.
> > > One peer-stats timeout was recorded at startup.
> > >
> > > We have published the patch, diagnostic experiments, reproducible
> > > build instructions, performance measurements and rollback procedures:
> > > https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/tree/999e9d083=
819976c85dde390cfae199e08db1a88
> > >
> > > Detailed evidence:
> > > https://github.com/lbudzynowski/ath10k-qca6174-dma-fix/blob/999e9d083=
819976c85dde390cfae199e08db1a88/evidence/followup-review.md
> > >
> > > Independent CI confirmed successful compilation and on-disk rollback
> > > in a container, not hardware. This is a local experimental workaround=
,
> > > not a proposed production fix. We have not established that the
> > > trigger or underlying cause is identical to either earlier report, no=
r
> > > that DMA quiescence is guaranteed during reset failure.
> > >
> > > This follow-up relates to both reports:
> > > - James Prestwood, "DMA write/fault when 802.11w is enabled" (23 May
> > > 2025): https://www.mail-archive.com/ath10k@lists.infradead.org/msg170=
88.html
> > > - Tom Janssens, "ath10k: QCA6174 hw3.2 DMAR write fault on RX of
> > > 802.11k Beacon Request (fw WLAN.RM.4.4.1-00309)" (22 September 2026):
> > > https://lore-kernel.gnuweeb.org/linux-wireless/CAAsBusP02gPx6=3Di6rYq=
Gr71xkUuCzpkG9ujE=3DDfuG2Y9qmPfXQ@mail.gmail.com/
> > >
> > > Further hardware validation and maintainer feedback would be greatly
> > > appreciated.
> > >
> >
> >
> > Hi =C5=81ukasz,
> >
> > Thanks for the reproduction and evidence =E2=80=94 useful independent c=
orroboration.
> >
> > I'm sending a fix to the ath10k list with a different approach: map the
> > skb DMA_BIDIRECTIONAL in the PMF-protected mgmt TX paths, instead of a
> > bounce page. It fixes the IOMMU permission directly, covers all three T=
X
> > paths, and has no per-frame alloc/memcpy. Verified on QCA6174 hw3.2 +
> > AMD-Vi: 5/5 faults without the fix, 0/5 with it.
> >
> > Janssens' RX Beacon Request case isn't covered =E2=80=94 RX is already
> > FROM_DEVICE (writable), likely a different root cause(Don't have the
> > log, just a simple analysis).
> >
> >
> > > Best regards,
> > > =C5=81ukasz Budzynowski & Athena (AI-assisted research)
> >

