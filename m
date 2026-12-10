Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899380;
	b=GtKIrdEb1Y5t8IuApeL8WhMbLq131HKq0EO2YlFFlM5JFaa+ckYjKSY9NOc2lRQ7WDBw
	 hfvbD356aw5AArTqLgGvEEV47aoannmXYDfGP7aPcGD+Wg2F4jQHK/COi3RzphJNNUMo2
	 7yu14eGZxSAmmRLUmqWhVXUXnby/EPiP0yGTk269q4Xgm0+VIVh30VhTt8TvZQG3E7rZB
	 TUiL88KXz4zsBKLgoULRTQ0i/mOfk0UVotp1XEtfAkp+tWUTnHoAQk07Wt4p65nbab9qC
	 uxiqPmzwBBqg6ETA3HCo8eusHXDlCdujPoVwyD5Vl5uY6FKKNzHfwI6OtBrMBVE6bsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899380;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=HSbRRv0/QEq+WbK2TeHOzB8Yr792enmMcMBonEE1aKE=;
	b=KfvLeEYp5q3hEAublZ0xiu8CyzMRJhwny1++o2DQeroIf0tW9FuU044xp1c6ePnxxnt/
	 GLostMpl14BIanve6ZWQIsuck2DbBV7ICiSzuNu33ijZERTj6ZTrzbT+bsI3ElCR/AjVk
	 toVoW91UmsmWx1oFYUFEUPZXNYJlkVnPkipy5Th8SveHhbotN9vbafL8+0dEmDcpeMx2/
	 hqB4xF4219yIwSnii93tmHyMqqBalpmsmiaW8jNu8RZgd54cGxjlg5MAZpCIEAAMMJpaL
	 kO2a6B2sZwLDIBUlZyZp8cWDcyqCse8+9HmjUk3l+Aqp+7jXorPcIcLazVE8GKYzUxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Tl+MdzXq;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB77606A31D;
	Thu, 10 Dec 2026 10:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Tl+MdzXq
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 48EEC1300F6F;
	Thu, 10 Dec 2026 05:42:58 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 05:42:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796899377; x=
	1796902977; bh=HSbRRv0/QEq+WbK2TeHOzB8Yr792enmMcMBonEE1aKE=; b=T
	l+MdzXqVJAc/mpA1hGrozMSIvWlajX5RzM0iX6kXDMhyNDRywnNGADq6Zbbx034k
	A8JM4CLxrHfXpziEey9UnN6V0X47hbnVQBlHGSt3iWSxY04A5o39HTGDlujSmVmB
	vF4K8GDKrUf/X2FpNUX8yBKNL+EJr13sJMzgiLleLTxTpQVbcq3qA9A5xcQlnmHy
	W6/5ic3R0KNFEO7Cjtnats1dl8AzsByYkiO3IbljaF0WZw+fkMOzPm9QaitfIGK0
	KfCKtjJafRSlG43al56Oxo97aAkOYor5t13FFJvBaaRDzVhNvTdwgptScK7lYktX
	HnfByuONDl9sIdhKienWg==
X-ME-Sender: <xms:LYIaa9_x1Ep2-lrdOxIR61hp9fCG66wFZjWM0mpaiXwqhWrOynPOZw>
    <xme:LYIaa8gpHGXXNZBgoFtUhtyqp0pkJpdK5NjJEBg_ARpU_f0Z-LTp68pKZopebRIAS
    LM9qK1rS8r--f4KbZiGVyyFJCok5qxOFxOl5EEJz_Ymyjf0gfxUeD2AMQ>
X-ME-Proxy-Cause: dmFkZTE+ydYI3VoCq1ndjHOQygaEt/4zitnK21M4fjWnn9Iye2BI63YpES1Lz2Rr6t/rkw
    0btE8fjJqmEmqssccwVUgDk7h5QlIzsbQSOWiZ844E6o++Fi278cd8ktuervp8RTdffV+s
    gUkwpgvCaOo7S+rBOQBi1PH618IOnZfT/FmyLY7Llk+YAaYz2VaqXne87tCCqve2tyJozO
    8jncl3lyCuQkWn1Eql5B0U7GfSndJEH4qfLUPGlo7tcExrD7ALJyEJlbP0fXeuGf+podhd
    b9tPAojGetWnmzhMbFZe7MmEbAbxR4Rr2l2yRE6cnPiagBwIuX7s5PS/y+9ZmgmnUyxLpo
    B3XSN7RFtKD/4nDB5BrsvcMxWZPDbtg8ixG2l8E7HLNs8cXCHwKuo4LoAkHmllbchZVkCV
    axnwnHM+HDGZQwAfYOdqeZmjTJknbXA8HRj/5KQWplr4zwBukOsSuiJGErnLoquO/eHMKd
    4P8+oPxyQnUUZSqMtOoT1eUR2WdJTVEhV1MaPOR+oR4BRmoJdZAUKhdmskPZqLwsbIOWBM
    j0q+895JT/34KQwWGQTCSREWsfyZPwt8u41t/n7vSvYN3MIr00HEld2RKIn6TvxAR5ESbp
    jpzU9ZGT3kwh7ektAyE+FfHFhcgjgCB1amm+qGrFXPBZQh4khI7g9UvdiNTA
X-ME-Proxy: <xmx:L4Iaawh4JW_wFLqvwo0GjIvpbE05UUmrnzldJTnaEDRDQuSL2k44Gw>
    <xmx:L4IaaxNcnVbhHr3hptoaNRWDv5E59yrSzCkB6sjA-uaNVyEyFpjuPQ>
    <xmx:L4IaazoIuCYInyPm-tDonEcZczJtQPLcOUykLYebzv6s2_HpwjBkOQ>
    <xmx:L4Iaa74isBdGwNu_Fyjbct9KMT9WtKGrTbNI0PFE19oc9zHamaF36g>
    <xmx:MYIaa8at7CRss_TyaLisK-2vcK9HyfK8_QhbDvCfZvQoMvvdZAgR7aSz>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C49BDF8009C; Thu, 10 Dec 2026 05:42:53 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AN7ABkWDp-Vw
Date: Thu, 10 Dec 2026 11:42:14 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: "Johan Hovold" <johan@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>,
 "Security Officers" <security@kernel.org>, "Willy Tarreau" <w@1wt.eu>,
 "Shuah Khan" <skhan@linuxfoundation.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, workflows@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <72f85024-5450-4bde-a44c-b50184016777@app.fastmail.com>
In-Reply-To: <2026121045-john-badland-8092@gregkh>
References: <20261210101755.2043272-1-johan@kernel.org>
 <CAMuHMdX-8SQqgJd-dM6C2H1qJsDHgek=JNWMkbfxPimi2QcnuQ@mail.gmail.com>
 <2026121045-john-badland-8092@gregkh>
Subject: Re: [PATCH] docs: security-bugs: add key points section
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Greg,

On Thu, Dec 10, 2026, at 11:35, Greg Kroah-Hartman wrote:
> On Thu, Dec 10, 2026 at 11:26:48AM +0100, Geert Uytterhoeven wrote:
>> On Thu, 10 Dec 2026 at 11:19, Johan Hovold <johan@kernel.org> wrote:
>> > Add an introductory key points (tl;dr) section to highlight some
>> > important but commonly overlooked instructions when reporting potential
>> > security issues.
>> >
>> > Acked-by: Willy Tarreau <w@1wt.eu>
>> > Signed-off-by: Johan Hovold <johan@kernel.org>
>> 
>> Thanks for your patch!
>> 
>> > --- a/Documentation/process/security-bugs.rst
>> > +++ b/Documentation/process/security-bugs.rst
>> > @@ -8,6 +8,17 @@ like to know when a security bug is found so that it can be fixed and
>> >  disclosed as quickly as possible. If you are a maintainer and received
>> >  a report, there is a section dedicated to you below.
>> >
>> > +Key points (tl;dr)
>> 
>> Upper-case "TL;DR" is more common.
>> 
>> > +------------------
>> > +* Always verify findings against Documentation/process/threat-model.rst
>> > +* Always verify findings against mainline (or latest kernel.org stable)
>> > +* Always include a properly formatted patch with LLM-assisted reports
>> 
>> Shouldn't LLM-assisted reports be optional?
>
> Of course they are, this is saying "if you have a LLM-assisted report,
> it MUST have a patch with it."

Thanks!

Warning: suggest parentheses around `with' within `include' ;-)

> Isn't English fun...

That's why we program using stricter defined languages than English
like *cough* *cough* C...

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
