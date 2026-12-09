Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802104;
	b=L/rE5qvAjNhDOvgOsKgFnuy77Sye8d/zBZ8IRrjjcsM2cmWGeI78wWd1hO1whNzUj1tE
	 a3ue9PG2qDQxsbQTMTTsdtAL1r2JCBCnj5pZO5rMRel7kptstXTRiSM829/PGfnpI1LzG
	 YVAWpSHdCr/SvMkg0XckQoeOZcgiJ1O1xqzBj3rQNyEOc3j30zRIjk8QCx3JmTx8TIqaf
	 AEyJeqAOE9QrsjvIRqA8E/0qyokIl74SAJ2Z2nKuAqShPX75+kckfSC8niRuEcQ6ZxYxT
	 +2y4CotUL2MU4Qe+unxp/YAvAfS9mzyn3pCy5RFQccviMjaF+Zm0Mi9EcQ5u71dr90A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=LXKJWSEFb+ZDCyvtt4T3OsfR5qjkZiafEkNewPQiLJY=;
	b=osn9Xziv6FjKC2ExLt6WMI3O4R97eNAUePjk+3x7bV1ozc2BzICWoiXQqHnw7m06UXk5
	 ALB3Bb914F6ivaf6ERNqkJTcx1asZQFHIe8qbV6DBMGHbIKEmfL5XDbxzpt6B2nzMH8pV
	 MBeL8Prako8wpbF1X4CDy5JhcBsUy5dXpioC0PxsMPUCvplib4UFx3+ZyQXayr/S46Tom
	 6MOqApylDp/qRosOf78uldaoxo41o1CJUUYWm/OIp9yo8D45p4NGZV09E/7kKK/sdVqoP
	 cmS6f7QSCKSwREshZEjvTHJI/wK+/pJ6TNa3H/LITJ/3/LySFZObdtco8bFQUCQovAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=T5QXYQpw;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9A1606A32F
	for <workflows@vger.kernel.org>; Wed,  9 Dec 2026 07:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB9A1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=T5QXYQpw
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b32daac9d7so4789227b3.0
        for <workflows@vger.kernel.org>; Tue, 08 Dec 2026 23:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796802103; x=1797406903; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LXKJWSEFb+ZDCyvtt4T3OsfR5qjkZiafEkNewPQiLJY=;
        b=T5QXYQpwF8AnvcmNsjILvlMjwjOwJ6Q/YzneoU+PSZrFZG1BW149mHrBj1+xokEQqL
         wnjqYplvj0xzPQLKx7TaVULQAO3Grox3TNNkdeHmu0gTUWU4o/P3zl0vSFynSgUNVX/p
         k9tMhSYtsPNSkReKdU4x45zwtM+CycGk75sZw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802103; x=1797406903;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LXKJWSEFb+ZDCyvtt4T3OsfR5qjkZiafEkNewPQiLJY=;
        b=uSZBPaz1DnjmRJ2o9sE8J+s1VDdyY6pZKoIQwHDMTv2BRTCbws5XmmqvGM+9VuZNNF
         /PUZlAYsvkeaspe6kL2aL21GU4B2RZsfB4wDyNCSYZG4GkVRcRpcDubVzpNbRmFUTKuh
         r62p8LAfFJJpNP5b25HJpGY9fguLGhd/scrxap8kbMHirD6MEALU/3e4BdtGa76NHnyl
         rwk64gkIYOjEjBCbPFUdHcfii74Ii78kBpFrD6ZpYkwJsHn6FENe07M0dzDIrOkRms+1
         sxYqwzKesGEH7UvDycsMnVyxD9nEKKFcRANnWXvldMkh4EYkN0utC1aKpkQh7SWkXmxt
         eJXA==
X-Forwarded-Encrypted: i=1; AL+hErEkLDfjfPid9boiEcUQJzN8DMQbBVPAWRFNYT3g8BD9WrWnkNsPAB5N1ovS7VY+IVX1RVwlrEYQbXU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uOZPALV1wUuAj6Vu8hRDX3uk4xiFk2KJQ3nBm2VEcl+yLjuLA
	dfgPJI7mBwJd3kOK2BCw3c0vFDT2mv0S4IzQccJ/EoZtJOZWrTIgpXLpIvn6rOKPqT8=
X-Gm-Gg: AZFdTZc/GpKGCuVSMTHx97t2Gu53owyfjkg6td3aNtneqn3aMFp/W3nOSgqB0PWAWMX
	NWykGN6q5PcXXe4CIc864Z6Ph2s23dlm9QvI2qHi2FOgVj5Iz5ByjM6XY4OmRL/FcQDZFrAqx4r
	O5pUHYaDiU9T7rZ/xDHA8g0GbQAg1K7ODmpG4L5LyTXobsIswpaf0FCRbfvFXoYc3brutuoNuav
	RR0jqn7aOiHEhK6b5Qgwo20/T+2dmNUW8Zf3GCXqT7l5vLcHn8JhSMO7wQB+3b5pFNTMr+cIXEP
	XWALlwGKuGfSX6+doHM+guV64M7bIkw16GZklnE3GfEukepJAlkYf7FXyx3Xq30tupeWRJVZxnO
	JvkImXmJzhbBSOEHSVgjmgLa7LfzS9daDkObg9nCtXj1tDyPApbIBDKqj/+kTDAHO1LcSYZBMj+
	0lF2gh9fuW8Yy5yyW1COOGfSiGwJAeCAJeJQguBRMntoEnrrc5hCSGklhX5UinjO+WUqLJp76U0
	4TUOkrm4M0S06b7GgQRjAnhj8t2lArCAFEPdXLG6234XUZTirte+JTjkovOnk67UgKyuPGjkG2b
	qHtMoo2spjDYdVvQH+VcVrkE7z7rTbIJxSRF8Vc3Su2ryMM232tfdz4gCAvabG0l813rYRZ8voo
	bUkOspVBJdBs2E9qwYShUjr3Ykr1l7HSAda13YG0e7mtl02Pl3mPtJ1GUQ7ouMTZgvCBc2ofLX1
	Gb7FiV++Az3iZVKB6kvAlOhAge8oUcReSOqv/TLj7KtXXibhDsFwFLSgzvAbMnGyUNu/pQtRLlt
	I4TVTbXlfQMSf3I6LY=
X-Received: by 2002:a05:690c:fca:b0:8b5:3360:f29f with SMTP id 00721157ae682-8b724e0397fmr26221957b3.14.1796802102849;
        Tue, 08 Dec 2026 23:41:42 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ed8b1sm6704347b3.38.2026.12.08.23.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:41:41 -0800 (PST)
Date: Wed, 09 Dec 2026 02:41:37 -0500
From: Chris Down <chris@chrisdown.name>
To: Andrea Righi <arighi@nvidia.com>
Cc: Jonathan Corbet <corbet@lwn.net>, workflows@vger.kernel.org,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, w@1wt.eu,
 sashal@kernel.org, rostedt@goodmis.org, tj@kernel.org,
 konstantin@linuxfoundation.org, ljs@kernel.org,
 laurent.pinchart@ideasonboard.com, kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] docs: coding-assistants: Tell assistants to search
 the lists for an earlier fix
In-Reply-To: <axj6dhTYcwJt1NvX@gpd4>
References: <cover.1796791543.git.chris@chrisdown.name>
 <cbfafb59e6bbc9a272cf03df5d227502f929ea0a.1796791543.git.chris@chrisdown.name>
 <axj6dhTYcwJt1NvX@gpd4>
Message-ID: <axkGMTSEjFALAj1i@chrisdown.name>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Andrea,

Andrea Righi writes:
>> +   If an earlier report or fix exists, stop here and tell the user about it.
>> +   If the archives could not be searched, say so explicitly.
>
>This seems to tell the agent to stop from writing a fix even when the
>earlier report has no pending fix. How about rephrasing it this way?
>
> If an earlier report exists, share it with the user. Check whether a
> pending or merged patch addresses the bug in the affected tree. If so,
> link to the patch, explain what was verified, and skip writing a
> duplicate. Otherwise, write a fix and verify it. If the archives could
> not be searched, say so explicitly.

It temporarily stops it, but that's on purpose, no? Or that is, it stops
and tells the user, so the user is the one who decides whether to go ahead.

My worry with the rewording is that "share it with the user" followed by
"Otherwise, write a fix" reads as that the agent should leave a note in the
output on the way to the next step. But more than likely the user will not
see that in the vast swathes of text flying by.
