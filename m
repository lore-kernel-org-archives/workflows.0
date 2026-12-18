Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630682;
	b=zQDz0DpdLCLsLeAYkScXUClPWT2n7uQg0k7RGpZXLEI+gDAn8sDfKysQ3CiQkD33FjL0
	 vJGIcy/mstFznI3GP7gtNTIfBiGTz6Z0nWWxMts5hDw6nb0ipfPOk3jfVsfKicRjiNaE2
	 mhgLn7d33w65zZH364oC8xXIDoxl3F8Rv9izEW7/qcU5cy3X3e18NvvmCjNV1PP5pXlN3
	 qtOfFDPZZwIdKChPxtX9gJ/xsXS2WJBxR4pvv+TTdne1jJCeTxVAJ/klueGqdtIHx1gb4
	 xL4vsGzw4Zu4V78oyOREDxq+/NNoiuQY4t5EB7iYUURTAjZ2aPRjELCKT5EzARs8BYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
	b=UB9Dfrytjzzc6hsKZJRmmgabZALYcKt+n/o5JJ4XvIFm6AuxyafdtY72xLrL4h2U1iCF
	 8y83h9Ttcjeap1d3Ve24ajlBzLe5UYH3xVowTrYuoHLo1+PlBTxVmS1GD2PwLXPkuSWTK
	 CoFa8rGwsX/DETfErIDJVgeXjWifKkKF/VL6vCTasspiMvDzKXyBglwvA8aXUbW0gAdYf
	 newi47mPHq3S2AX0+Dd+9W1yu+dNkF6rFYx9J5YIXEC3amtQbEN6CM/fUhm9+TKZVjrXQ
	 Dfnnh6joHsrqMlrR7tDrswdBJwiMvPJwKWi2bw2m6++au6XovJI5wPXEHD/0qfTATYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F31B606A682
	for <workflows@vger.kernel.org>; Fri, 18 Dec 2026 21:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F31B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P5Maw209
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3091303a12.1
        for <workflows@vger.kernel.org>; Fri, 18 Dec 2026 13:51:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630680; cv=none;
        d=google.com; s=arc-20260327;
        b=OIBZRyHwEAMd7/Ql0BCKCzJGn9jPa0Y2UK2qM0OgkVcQchK2sA6Eap8rKnGHs4q3jT
         usqv5We1Wf4G3hGqSvycMbxnwKglth9rxo9XsO+Q4UWkP5ZjvfalMxWIapo8zxwhjc4g
         jhNWwrY4NLZVc7VGPbZlThMqC+Bk9gZJYXrvVyiD8ZRReHhOc2qC2H7gih8LK4z+IBqF
         M4Wf0oM9yEJzvt2MUs6rvMRCn3jN+BYJ9RoQ6PbLZZpRunZQfmRH4TlPfV4PcK++XGSM
         jY0BGjGY32x/3oBDUZG2J/EZoqwVIDcRoeyVPHAZiO5yuFMeT4V0tEI3+Ljn9WUq/58u
         6hnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        fh=0quqTe7SDUDw/FSPIHMGFepaC7gRp0bTguZI7tD16CI=;
        b=nN500pvA7qU5wekqsiP5Qzhv7E9ecchAvWR/H60yD4FhOsXYvpzbQVDuSa1CYBUk1x
         F7omZ8n87e4dnp+zshOlbyZgwBhKqYBo4xthXMlPv7W+2d9CAWPAp2139VXCGS39/slO
         qXyYIwVILCLPFci4L+KMxnrPX/O5XuL65HYsHT3oDDEpPBvVdnNAD3gJkjInvSL7GZqQ
         U87kFFVZJz/CsJoCz9eC5NTkPOHe85LVIOs9B7XS5qXbKdTfjtxJNf/9GqDofu/6jwbp
         o+bVv0TPUb83GZpBQb2JpLB3M3LEhSdgQmHNhEDHPk+y8bFy0FF1B2BHLZmKfCdbyzGy
         LGxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630680; x=1798235480; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=P5Maw209lG7IYFWUoK06chLCe13TacoM1moM88Qn4Ge2zObU5YsUGbiPd4qHONwgwn
         beSrzJSp05APHsDi1m805SKM7xesNeUJv6Jj5Su4SwjvObpmec4o13gu3ULg37qXxmxr
         ur9mITtyrKQMfZTJsIE273vRq9f/7Phw/YZMs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630680; x=1798235480;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SHv45oXBiAXK0z00H6dj/B96+avl9aoMUTslbfmjw/c=;
        b=W2kq1/t714CvORW+kPPgEUtHRm3df5fuzp2EGXkgUsR6KKeOnzu4x/Col2aa4nUcxJ
         Ir4Jfef3jbuLfzLgk52qz2yjgUUS0tUwh6iT64BwLYwgH9dsbuR0EOHQ6v26feOwsmJX
         AbERjKKrziFOT1ErN1Z/NDizxpZwXMOcSOhXV/L/p+vgX9Ug/FXpuglz7RhKZ1jmnfdc
         YAM8lOu0VYrqqGB5GDatCiJA7HlLqvn2NEjrw7hIqrHVINyuEvuPn5j/8MvN3HjuRD84
         AlIOLp563JX4IV2tM3A2rgNt02VypNwpF6ijE1Wtd6AiJIId5yc3Qwi1sdHumZWVXGKO
         kUSQ==
X-Forwarded-Encrypted: i=1; AL+hErFnVULeUI1lBzTYuD5VLxCbieItKYMnfqRe4NSsj2rotCfOkpe6DhfyfNYgSxd2OfsnqMvzE8Fw1Hs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEf/AkUjaHheVejDYLAF8ZZ5KFCNHOiYQWBVX5SXL+MNv3scho2
	yN3C98ej/+nvviOMwnpvsydHGFLXziBaEsPnNrQvo0c3ijcjjUjszMPab6FAC0az6CAVYKg5jl4
	YtxCKjebAQPipppUiSNslEOLFhfdE+h9ShGwhMnZN
X-Gm-Gg: AZFdTZcVucJY+U2vxU5tZzBJR8pmLjHID+JhK0lr+Z1f09IBRyJKO5bk1IuycyjMy9E
	X5VMwIrtp06AJkv9yP8lWkmXDmWdWcZDWzWwvOlHkcIiHYv/cneS+c6Qe25q/QcWrCj0YLlx9Ds
	a45dGBxySGKfayjI7jWYhUA8tYqxMmhOp6gC9kwBc2Y/69F03tLRz2D3MP8NfSUErdYeffFU7ju
	GyY2rrPZFdo4DspvqZ20QRHnKWQcJ8Ho+mOre6jYkejkUly+5sdsVV/i7hlO7j7bn4lF9wumDfL
	MlfrdCc3/smEF5Mc+4nIcd4RUZ8SlQ2+xJddBSuQa/Q4X6t8qIOfTY2IvxAREjsP8mTGQkJQ1wR
	qI9yxdcBEd8PaYt7aIXNupawsF00Cs6W8aNwNnmvzO4oX4doGdPTo6xnEgr77yOFMcBd1Yie/Vg
	m7H23iJ9aPLqyPOFrW
X-Received: by 2002:a05:6402:c11b:b0:6c6:b09a:ac8c with SMTP id
 4fb4d7f45d1cf-6cb36444920mr3313398a12.39.1797630680488; Fri, 18 Dec 2026
 13:51:20 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 16:51:18 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 15:01:27 -0800
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113210918.356261-1-dianders@chromium.org>
References: <20261113210918.356261-1-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 16:51:18 -0500
X-Gm-Features: Aa3M54pW3FO-g-bCz6J0XlLRi3pq81TLmfKe8aK6PK2bLkpjm7Y3c-2r5ROsBZs
Message-ID: <CAFLszTi_C+dJY6j4CF2ermA033PFBW6jMNGoYe2vstziiXLOjg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/5] arm64: Add FIT configurations for
 sc7180-trogdor and google,lga
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Bjorn Andersson <andersson@kernel.org>, David Sterba <dsterba@suse.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Poimboeuf <jpoimboe@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Manuel Ebner <manuelebnerli@mailbox.org>, 
	Marco Elver <elver@google.com>, Mark Rutland <mark.rutland@arm.com>, 
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, Nick Terrell <terrelln@fb.com>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, cros-qcom-dts-watchers@chromium.org, 
	linux-doc@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Doug,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:

> 1. It uses a checked-in `.fitconfig` configuration file alongside the
>    `.dts` files to select which DTBs belong in the FIT image and to
>    associate metadata with each board's configuration in
>    `scripts/make_fit.py` [1].

Thanks for reworking this - it is a lot smaller and simpler than v1.

On v1 you said the list would need to be updated in parallel with the
Makefile but you didn't see a significantly better way to do it, and
that you wanted the list to limit which DTBs get compiled. Both are
fair, but the trogdor file shows the cost: it holds nothing but the 47
section headers already listed in qcom/Makefile, so a new trogdor
board added to the Makefile is silently left out of the FIT unless
someone also updates the .fitconfig file. Since you are reworking the
format for v3 anyway (the dtb-dir section), perhaps a section name
could be a glob such as 'sc7180-trogdor-*.dtb' ? That still limits
what is compiled, since the filter in Makefile.dtbs can take the same
pattern with % in place of * and match it against all-dtb. A family
with no per-board metadata then needs only one line, and lga can still
use one section per board. What do you think?

Regards,
Simon
