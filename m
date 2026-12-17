Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55068606A333
	for <ath10k@archiver.kernel.org>; Thu, 17 Dec 2026 16:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OC0ds5A1;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=PBKTWyyM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VjZHG2H+75TdphJFspgeBk/o9dW/LYejnqmCYF79NAw=; b=OC0ds5A1zZfuZm
	0rQwgZ6HyFaDilC8jbUdsDRzKOIJyEyNvLxtOXpQ6M9itNZQK2p6GG0xMITKS4dGXbLhzAc7mmAkv
	raBkckMzY8NRqGEpHREJOuE+3nHM51CzYSJurWIzCq7wt0fNragKaeo9c7NqBCPB10yQh/uCbjL6C
	YGmPtuBSIovNozKOFvROkYu97I9/z030/d1O875iXMTfto0TvS0jCL8ucP1ZQK5t6IJNK3n/TjiO6
	fjsxC+KN3hb78DqyvfJL2J8pFFMTmfwpMBruQLJd3a7VwFcO6xi3LR+WDC/t5eY4U0XYUE9JytEYt
	e62TeosnXwFkn8rp0oYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEGM-0000000HLQ7-3YgW;
	Thu, 17 Dec 2026 16:23:26 +0000
Received: from morty.yoxcu.de ([2a03:4000:4d:ce0:247a:4aff:fec8:b5a6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEGJ-0000000HLO6-3zyE
	for ath10k@lists.infradead.org;
	Thu, 17 Dec 2026 16:23:25 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3AA941D86D70;
	Thu, 17 Dec 2026 17:23:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1797524594; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references:autocrypt;
	bh=VjZHG2H+75TdphJFspgeBk/o9dW/LYejnqmCYF79NAw=;
	b=PBKTWyyMr65VzmSgdX0w79TNI5QwOlFOxsu7IC6KlWt6FwM5zgrEKNbqCrRXr3pD51t+3o
	Tg5GcMKP974YwnsR30gZVm0MICmKp+sGD1tPe4NK6uAhIStCiyaBFkHM/wFTEHxpnUVgzV
	R8xxnWeuCm/hLE4G8OFWFwvzX56WxsVZt12BB014HtYNukIJ7TKnuHZ28pqw7Xb2zO/vVD
	Tb73nLdvkMe2NVLKbudGW8dtKFXB+0/fSdP6aZXFbtYiHbW4KtSNmeZJ1xnlZ7+AOePeWi
	jCeTc2TO2L178N/1/mJWSlAm/W4nCt/dxVRTcrrZxGdgC1GfG4XzRwTc/PXZrw==
Message-ID: <72847498-a4da-4288-bbe9-9e652169137f@yoxcu.de>
Date: Thu, 17 Dec 2026 17:23:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] wifi: ath10k: report WoW wakeups to the PM core
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
 ath10k@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261209133448.1144601-1-mick@yoxcu.de>
 <20261209133448.1144601-4-mick@yoxcu.de>
 <CAFEp6-1+OAsTMesu_EUXfqBHjzZG3wUvktqfPCVwVHEwuFiGog@mail.gmail.com>
From: Michael Auer <mick@yoxcu.de>
Content-Language: en-US
Autocrypt: addr=mick@yoxcu.de; keydata=
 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
 ShbHn51QMVl4y3nkTQ==
In-Reply-To: <CAFEp6-1+OAsTMesu_EUXfqBHjzZG3wUvktqfPCVwVHEwuFiGog@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082324_370959_FB6DEBF7 
X-CRM114-Status: GOOD (  27.30  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Loic,

On Tue, Dec 15, 2026 at 3:20 PM Loic Poulain wrote:
 >> +    if (ev.wake_reason != WOW_REASON_UNSPECIFIED)
 >> +        pm_wakeup_event(ar->dev, 0);
 >
 > Do we also get this kind of wakeup event when resuming from the host
 > side?

Yes, on every resume. ath10k_wow_op_resume() sends
WMI_WOW_HOSTWAKEUP_FROM_SLEEP_CMDID and waits for this event in
ath10k_wow_wakeup(). So the firmware sends it also when the host woke
for another reason, and then the reason is WOW_REASON_UNSPECIFIED.

 > In that case, the wakeup is likely triggered by the device event IRQ.
 > So even if the device doesn't report a specific wakeup reason, this
 > IRQ is probably the underlying cause of the resume?

In that case the IRQ only carries the reply to our own command, from
the resume path, after the system has already woken up. When the
firmware wakes the host, the wake IRQ (CE 2, armed in
ath10k_snoc_hif_suspend()) ends the suspend, and the reply then
carries the firmware's reason.

I checked this in the wake logs of my phone (kprobes on
pm_system_irq_wakeup() and on the parsed wake reason, one month, about
14000 resumes):

- 5892 resumes were woken by the WLAN wake IRQ. All of them reported a
   reason, mostly 9 (PATTERN_MATCH_FOUND) and 38 (ACTION_FRAME_RECV).
   None reported only UNSPECIFIED.
- 3455 resumes reported UNSPECIFIED. They were woken by another device
   (IPA, Bluetooth UART, RTC alarm, power key, USB), or no wake IRQ was
   logged (for example aborted suspends).

If we reported UNSPECIFIED too, the power key or an RTC alarm would
count as a WLAN wakeup as well. And the wake IRQ itself is not counted
for the device: pm_system_irq_wakeup() only records the IRQ number. So
the reason is the only place where the driver can tell the two cases
apart. I could only check this on WCN3990.

Michael

On 12/15/26 15:20, Loic Poulain wrote:
> Hi Michael,
>
> On Wed, Dec 9, 2026 at 2:35 PM Michael Auer <mick@yoxcu.de> wrote:
>> ath10k does not report a WoW wakeup to the PM core, so the wakeup
>> source of the device never counts it, and user space cannot tell a
>> network wakeup from other resumes. Plasma's powerdevil, for example,
>> checks the wakeup_count of each wakeup source after resume. It keeps
>> the display off after a network wakeup and turns it on otherwise.
>>
>> Call pm_wakeup_event() when the firmware reports a wake reason other
>> than WOW_REASON_UNSPECIFIED, which it uses when the host resumed for
>> another reason. iwlwifi does the same since commit 06ae2ad413d2
>> ("iwlwifi: mvm: report wakeup for wowlan").
>>
>> Report it before completing wow.wakeup_completed. Once the resume path
>> continues, the system resume can finish and stop counting wakeup
>> events before the report.
>>
>> On a OnePlus 6 the wakeup source of the WLAN device now counts WoW
>> wakeups, and powerdevil keeps the display off for them.
>>
>> Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1
>>
>> Signed-off-by: Michael Auer <mick@yoxcu.de>
>> ---
>> v3: unchanged
>> v2: report the wakeup before complete(), also on the parse error path
>>
>>   drivers/net/wireless/ath/ath10k/wmi.c | 13 ++++++++++---
>>   1 file changed, 10 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless/ath/ath10k/wmi.c
>> index eca6bb189577..e12fdd5aabc8 100644
>> --- a/drivers/net/wireless/ath/ath10k/wmi.c
>> +++ b/drivers/net/wireless/ath/ath10k/wmi.c
>> @@ -4665,16 +4665,23 @@ void ath10k_wmi_event_wow_wakeup_host(struct ath10k *ar, struct sk_buff *skb)
>>          struct wmi_wow_ev_arg ev = {};
>>          int ret;
>>
>> -       complete(&ar->wow.wakeup_completed);
>> -
>>          ret = ath10k_wmi_pull_wow_event(ar, skb, &ev);
>>          if (ret) {
>>                  ath10k_warn(ar, "failed to parse wow wakeup event: %d\n", ret);
>> -               return;
>> +               goto out;
>>          }
>>
>>          ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %d %s\n",
>>                     ev.wake_reason, wow_reason(ev.wake_reason));
>> +
>> +       /* UNSPECIFIED: the host resumed for another reason. Report before
>> +        * the completion, so the system resume cannot finish first.
>> +        */
>> +       if (ev.wake_reason != WOW_REASON_UNSPECIFIED)
>> +               pm_wakeup_event(ar->dev, 0);
> Do we also get this kind of wakeup event when resuming from the host
> side? In that case, the wakeup is likely triggered by the device event
> IRQ. So even if the device doesn't report a specific wakeup reason,
> this IRQ is probably the underlying cause of the resume?
>
>> +
>> +out:
>> +       complete(&ar->wow.wakeup_completed);
>>   }
>>
>>   void ath10k_wmi_event_dcs_interference(struct ath10k *ar, struct sk_buff *skb)
>> --
>> 2.43.0
>>

