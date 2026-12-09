Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD14606A32D
	for <ath10k@archiver.kernel.org>; Wed,  9 Dec 2026 11:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K8Pw5wvb;
	dkim=pass (2048-bit key) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=N4bM+yCM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hFhuL/N4egKIAGAFkNTRkmPf+vIiDvy/voQbbF6n5wY=; b=K8Pw5wvbkapdKLTWeM5zRbcyG6
	AOxfrlG5ya23EIBqSrG5MHDdQzczEYXwnGkXRPH8h8RqQJTmiUC6d1h9pshmvxlTjVGNIyBbjYn4Y
	xmMmMErSHEnkgqzvN65JmJrfghBYsGSQbGXVxBDFFX0+SMsryojovATigpP8kCBOHk0p7fZXNEIAE
	OFvJNgaDZCvL66oHahHvHdd56wmSp2hYxCFQymrGwdq0sE/xn/eFgivcg6kT0++VXHvTLloq/NnIv
	6wYUjP1pX36DwA4mRhUrnC83c3cTnfY3rfzjHJy7j6q68UIiQg3Tpo0BGNdgLdmXYJ4D1Lr7/ey78
	x+G1LnVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFoc-0000000Bnul-1DYI;
	Wed, 09 Dec 2026 11:26:30 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFoZ-0000000Bnrp-1JYZ
	for ath10k@lists.infradead.org;
	Wed, 09 Dec 2026 11:26:28 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c5336a723adso91338366b.2
        for <ath10k@lists.infradead.org>; Wed, 09 Dec 2026 03:26:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796815584; cv=none;
        d=google.com; s=arc-20260327;
        b=GiVThMAaEoQcNSREykidD+Qxlmux2cXM66jfLij/UcS9IirGLPGxPjWab9A+vqW2zB
         dUAltlQ/wT2HbRJiiXHMyxTxSpeFwOytquZ0SPBzLEZXw6/YXfgyi3xEX+VolDE3Q2eV
         uS9SR6LIGvr6Jw6hF3MGnrm3aYKwrT++XW7I6HkFW+0KcUPlEY9dOwDGd8jtzubiAN2k
         BbqmufmGMpseyTof+9PeD2FkrSpi/s97k2w7bfGfgEnWnwl5yzpkfzfc0m4IEMD0ZDIe
         5UUrHUSrwrJDdGNwx11xi7Ra56+FbNUvhpnYJHnIY6Tbd8EEVKEqpq1Qu7xXQ22CfYj5
         gx2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hFhuL/N4egKIAGAFkNTRkmPf+vIiDvy/voQbbF6n5wY=;
        fh=RJliRN1qCMb3NyqHRZJMOcifYRJdDA4yU/bw1ZM39ns=;
        b=QOjLK/+f+OYFPdtCmQWGUJk9Ml6YCAeDzquSL41ZwBIATEY5M0whIVnyizC/fXbkIp
         8Snytwyp1Qh7fCeY0zjFoz8KMKXX7SoY6UAxuoUDGCq/4nRpG43sFKhMbFtfaG0DiJWK
         c2xC6AE6TwDk+CGIK6f8mkcAvK1gd+M2585PzqaTnq9Ti4imavXRMzsTFSIDhnzh6xU4
         fqTIaxfxFS/CvR31RSRhrcPdLH3EA9JP6ckzNvE1VcgiL97zWDqfU5YyHcariprDrQ42
         2mSgOhedYPidLT/gEyvV3JrGDjRbJI5FjI5FurC+7wUpacBsOkTO88aoJJVLFKJLLDmF
         ngxA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796815584; x=1797420384; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hFhuL/N4egKIAGAFkNTRkmPf+vIiDvy/voQbbF6n5wY=;
        b=N4bM+yCMks3TzHqyBi8GCWbaELTvIIq2Uv8twDE03LGd/WjfgGwAmCYOoAVF26b1mi
         LI5Fl7unN6atPpbpE75azZnXRa4+lm73nC4le1xO5p1XYrfdVwxI2+d9JqASR4wZqM5Y
         7csm7uV3RGZV0SDPt9rUOPNSkdWrp4XQihc2ikuTVhQjL+ar+6GpQI4fhk1zSixYeGoH
         gg2yZWUwCcCEXrwuzGGTuNE4+qBIbhGtGEBGqDgRg81odeQPqZNgVtNvC5lOsemY7Pd+
         Cupxj6yi4Wi1G0XRmiChhFNIU2EOdDbHlqoZOZPzH3Vu+l3c0IKnw8BEs+EtJg9tSgvl
         zIgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815584; x=1797420384;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hFhuL/N4egKIAGAFkNTRkmPf+vIiDvy/voQbbF6n5wY=;
        b=THaqHiJgHPT1MK37E0ItB+bs/GXP9TUFFfr3YagBnHxMAcUVSZXXO/LpsmsmoKnda1
         V3Fpmwp5F4MMvEzPWW3FbDOh+C1lXLeuKJhcTu7BGFd2a6Q3w50qFEvRrQQZv5O/1NOM
         lqiDXJfcDaJ9WuUXNXXZIgjM/DO4ppgiQKbrIz7hmUvwQMP2VN8p0qWz8fh0bKRw/8Ao
         F76ZYnQksDrGhUBs39oAiBpkKQb55Bu1PF890ryANt9lBYIXg/Fo+5HQAiGsKiSkAfJI
         UdN1SNkM+6pjU0awRCi0FpEb5l0JcBTWLqAY/qtZPazeP4Jh6rRAtRimXyvZwtZydna8
         qNng==
X-Forwarded-Encrypted: i=1; AL+hErH5r8BUjFLZkS4s3DeRGOVe+RFSrnxTsWhbyuDnmygt7v5TPPOVO+hHWzx9fHDZ1y19HFzxRvU=@lists.infradead.org
X-Gm-Message-State: AB4q+uG4bPTfUop/+hxF0lfWXZeqfsQFkvLL2kecPp8b+udl3cg2bQBm
	atRGENKrvPjXwaGzvMV2NfxrUG7BpDumYHt8jI1j1u4NfKFcBN/KoL0nnzn3BMVKFLf5+CPZTzx
	N5QJw30kjWm+Azf5tJfnTVE7jo8EG4Qh8Bbgr9Z4y
X-Gm-Gg: AZFdTZcTpB0EzAb8+5TXSV43DCBaGjpMYrrNiUj6Vbu5geIKEVCFN4Tb3JA2FYMipSN
	fh15ojeSDSNqy/e6UICTy/H49u+fL/fSV0Uo6g3wjzPFfBjC1ZWEsjCWLYilwBeBfd4uDsJhx9s
	OusMNG8drR8kppOgsECmAj+mRzEpEBNNIJKcxqq6A5mvPEhCJSbBJEDjW5zyA3tNTGMG7suTPrz
	I69+pSkoQ2m9FnhW5s2ybuQEljoGtYGAZMgf54c3lTpgOjqU7zL2uyG1CY9vnkwg6YjesOr7YqN
	fcT1YtfLp/eZL4qIghY3fpgujk/RZdlXXnb0ofnlDrLfsoe8qbyaXPFTqGybL5t5sZIpG7uc+Xy
	bfjMLhCu043HSqKmwV0Sm3hjgNXzxqacbCqy/fyXngZDqYDHfiEVNE/cGxI5UyeHsAaaUFFHLFp
	9p635e3B1LyDbnn5gnjZ/v55iPw/fufplLs0dJPzmgdVJCA0a41Mbg8w==
X-Received: by 2002:a17:906:1710:b0:c54:cfb7:892d with SMTP id
 a640c23a62f3a-c55965c3f85mr161029866b.32.1796815583698; Wed, 09 Dec 2026
 03:26:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <20261016-ath10k-series-v1-send-v1-1-c847697b3558@nagashi.ma>
 <CAFEp6-2xY_gM=FRUp3R30TZ-NgT=-eYnyz_BPE0vxEenv+202w@mail.gmail.com>
 <CACB3TCKq--tdL6j+uGR_dxGdy-gHxQhY8p0h6xxqi_4Fd3VEOQ@mail.gmail.com>
 <c45bdcae-63da-4552-9e35-59ec6a71621a@gmail.com> <CAFEp6-36Fc15uDWSR=v+xCMhERbkhggZOBoEFTF7pAcRLz_vFw@mail.gmail.com>
 <CACB3TC+NVYPbNKeOu9aAnRaCUTTon4PAO+kp_QbLqL6qd37aeA@mail.gmail.com>
 <CAFEp6-0AJ3uGn0pR7y7+PLhjf6AMYb2aBvPpq9J3QFRk9XJv1Q@mail.gmail.com>
 <CACB3TCKw=BCtRpJQ6N=moO+qpVu-Zd+J8LfV6S8pX1JiKS5+7w@mail.gmail.com> <20261113205533.3021-1-_@tawheed.cc>
In-Reply-To: <20261113205533.3021-1-_@tawheed.cc>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Wed, 9 Dec 2026 20:25:57 +0900
X-Gm-Features: Aa3M54qZ2M9z2-ipzq6hc3yz8rgEuyxaAWA1GMnTfuv5CqjSDDyiSS3N7DsGK4U
Message-ID: <CACB3TCLn+S9G77Vj03KzVw48rrFh77R5fTACaaZGhav+Y-zmDg@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/3] wifi: ath10k: set the PMF peer flag on WCN3990
To: Tawheed Makhdoomi <_@tawheed.cc>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, "Conn O'Griofa" <connogriofa@gmail.com>, 
	Jeff Johnson <jjohnson@kernel.org>, David Heidelberg <david@ixit.cz>, 
	Fabricio Akio <fabricioakio@gmail.com>, linux-wireless@vger.kernel.org, 
	ath10k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032627_403885_C7BDEB0B 
X-CRM114-Status: GOOD (  10.99  )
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

Hi Tawheed,

On Fri, Nov 13, 2026 at 3:55 PM Tawheed Makhdoomi wrote:
> So on WLAN.HL.3.2.0.c8 the shared hw1.0 file works with mfp-support
> added. I have two of these machines and can test a proposed update of
> that file, and give a Tested-by for it, if that helps it along.

Thank you for the detailed data, and sorry for the late reply. Yes,
please.

Loic's condition for changing the shared file is a test with
WLAN.HL.2.0-01387, the wlanmdsp linux-firmware ships with it [1].
Your WLAN.HL.3.2.0.c8 result supports the change, but does not meet
that condition by itself.

Could you run the remaining steps of the test procedure [2] with the
shared file plus the bit: iperf3 up and down (-R) on the WPA3-SAE AP
with PMF, and on WPA2 (or your non-PMF node); about 10 reconnects to
the WPA3 AP, with the time each one takes; and a check of dmesg for
"firmware crashed". Please use this exact file, so that your
Tested-by covers the one I would send:

  cp firmware-5.bin firmware-5.mfp.bin
  ath10k-fwencoder --modify --timestamp=1539237028 \
      --features=wowlan,mgmt-tx-by-ref,non-bmi,mfp-support \
      firmware-5.mfp.bin

It changes the same byte as your edit (40 00 0c -> 40 10 0c) and
keeps the stock timestamp. md5sum: 7218bcced78fedb354472ea6c6510539.
If your edited file already has this md5sum, it is the same file, and
your earlier numbers count for it too; then only the remaining steps
are needed.

I'll send the update to the ath10k list with your Tested-by once there
is also an 01387 result, or once Jeff and Loic say that is enough.

[1] https://lists.infradead.org/pipermail/ath10k/2026-November/017445.html
[2] https://lists.infradead.org/pipermail/ath10k/2026-November/017446.html

I worked this out with Claude (AI), and AI helped me write the English.

Thanks,
Shunsuke Nagashima

