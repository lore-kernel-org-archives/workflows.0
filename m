Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000324;
	b=B7tFiU1YN8990lt+Dr24NuHQJcfo8hKzNBZTSeSswXs0iCZroDWSUSwM7Nt9iK87o20y
	 7xatoMTxrI44hgUit3hNCjA/fvLuL/vcOOH7lIvV1ZHs7CLWnezzpksvczC5Oh7xKF7cL
	 aanD2sVksNZH6uFPsJv24DLrl6e2C6B9j8Ud3bdaNtQDA4/9/Lo2UTZkquWi5dg6n61Xe
	 RVGQbe+WoMD8wHZwYI5bbS5GtTfVyOMMgJmATNa+Ac1atKhXtzMLSG1uWfLZEZS3+Srv+
	 yDFMA1XsILLjHmAYFrci2RTuQPKRT3v9ShGJOlb8nb7kDxByxDga6bXNGp1Cp6M49nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
	b=AKdx0lPPeJb40+Zl40IWFLBDSRGDtL0FloGD7aBPj29XiNSm9tE2QlDuCenQVTWRLzO/
	 p4Bc7ATKB5GjwCdSPrGhDLf95kNDWjSaopdNegjH89KJxAYijjGIXnapirLGCXuhFlk1g
	 dpRqXp9B8G18i3XVbXg2d3yxLMi+Z21hqWeqfNNj6tYo4pont9z+wi19XdxFhDIDFh9mw
	 fiVA3E7VsnMVEHf/WhLx/cF1+NRcwh1+u/f60fQD6UHS/cCr10K/7YN4CyWvgnHdt73Kh
	 rZV/Xqykc0QCZVZkmRUkaKxrZDY4wVVLvRN9oH/OVPPFruy+LyA5BAUgUj03HbucQGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VHIOyF4h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E68606A32E
	for <workflows@vger.kernel.org>; Fri, 11 Dec 2026 14:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E68606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VHIOyF4h
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-18818daa3e7so335701c88.0
        for <workflows@vger.kernel.org>; Fri, 11 Dec 2026 06:45:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000323; cv=none;
        d=google.com; s=arc-20260327;
        b=XBruGlFo5NFJfIeBpwSOLd4guWLeHfw9NZ+j+iGVz7/5lpE5kP9Ja469RTiLVYG7Ke
         mbVyTnf4iPII9CST6Y/taKIRvjAmPWb885/liDRWujqc6b/FSzKDSuiaDD6jXee8eQRj
         vo1VGdxB9DjvGqdrfxML5yrD2Z/Ki3oCfoAUMIlBG46LymbrT3uq7eOsCyALvhpyNQ6J
         7vlnLYkgRm9pO4yyLyuNTvBnUJ/BkagdsmkNlBYMI/eN/DC2bzIcDv0ntCtAWXeAIKU2
         qTwE+psTd1WDZp2aWHEMM9EX3JEJCd0Ba9YAr66fx0jUkwfGfBdYi6U9WOo0Mpe4sSqk
         ODXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
        fh=fTL7LssIfU1MDMk9Taa0Q1q3W7HZ/JqJeo7E2OwyvB8=;
        b=DtUpQpO9DXKiJVwGs0SdVlyv6JJZTO1ayjbsSUDhrRzFnOEgzU4yk5Y6dt/8Id9LbK
         nlF2DWazw6jVua5gJ+PNXtXO9wIkxskbrC/CXOt3fj+BK4Dh3xkLEeAYvwGy72Zv0YtB
         1LFHLh/6M+bifpmNNk6ELcGwwxyP6Z+0+77NB3hGEzWO6anDQ/8eJExExAuu6CCf07jZ
         csNRdzSc26OJkFZVhV9SAFiraGZf67zdJYKnBxLYEtvfj/+0i8y7p2ZfUeAqMSzdpkUg
         5gLxosmARLNPHOknMqfV7WAYkhbQZUqK8n7taKCgyvMSmdeK2zQypsUejp0/jl4Od9Pi
         kiGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797000323; x=1797605123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
        b=VHIOyF4hgmCo34XUZ7skzGvLrpCMOyEUJKDgnCyBtvT22Bd6RzDxlFy+zZ9+e0UF55
         PtcthLoXyx5lL77UbvPwVxVkHm/jmZhCAc8Znwyv77axSvpS46fguY+QtrrshxEBvp9l
         tGeEWjSp8YVgjPYyaPNoj7tEbGb1VqMoHJSJb74IqSgMbo/Yd8KC6wFHgcKLzQpu49vv
         mSD+30GY8wGBMiCxBCrVwaXOPqHLf8j3V07DCLe6UqZh4991C0vwCwR6lkY6snpBpDiA
         U7OIzp+nq/AgLmyQamuorxsarrHErYSlVMOzfX9FBErKiXZParK1ZeizdHxTu+qz40iv
         kKXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000323; x=1797605123;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
        b=X4GffR9TwEpmQeCX70iXKQPV9w//miamFulsvXd60xK0ITBKsL2stUFmmtrotbHj/4
         xnaRowt0GwFDTv5NiCGweqgwzuzTdsXp1bNH56x+gh2BPug8z6/9r4DgcN9EfPR5Imep
         IIfUqcU0Ak/3lBX5ldgV1+xh3Y/bCxB3+TrlJKIt9JjB4B+uD3fRPSdsSqpJplFmkh5V
         0xcu1E2jeqMYAtCT+yVtTokBvOBc6FVJ5KRxiDfUfzjvn3jVIVHx7hT/rWpm7jsya93f
         s4ouGcGdPBLARE5W4NFYrZmEL+/nPSLwEouRovxzDysJzJiwVUh1pqo0ygxuFN6uFPbr
         AWdQ==
X-Forwarded-Encrypted: i=1; AL+hErEUdhIwEmI3BxH8oh+ti4n4InfUwpV95YKmGIpjpEo8O45ZoQq6Ypv44P042Qr8/1nMOxNGGOs5Nlc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8F0Jybg7a1TIErLB2UbfTD1IigDvI5DXvLVqeesmrMnlZmmUU
	zecy0vdqhoPSEZfVVS6d7kbQZH3TMgmCsfKLEF7q1mQKKJyDwwCiDPBTsfHhaA6E8amXRzS52nD
	IGDWbvgQ7zFaIvoU+5DRQtScdOkd1ELETiGR/E0Qd
X-Gm-Gg: AZFdTZc+pcROHgJKyZC1PgSDkrFd5nFXCHWSu0alNDQo6UI+v3z5Jx6/MKxcw2HuVvB
	N9JQEP+qMS8JQrARyir1sibVV/RS/NMztp0w2+wT3NB7AyMqdg8UQmqIvg+KHg90xO6SF4/2F0O
	GaNNPjHiR1jTQCRJFr9bOSi6ahIpf3aR3ky3TQiS+wWt858upKVf6FwoaTqADWpb2TB+C+s/bQs
	1khd0CqNDy/ru6CjdmY2MF/pAwFTHYZGkc4iLPippre7ckxbURuuIUPSHOf4cymDsY1UD6mv6Wc
	7smh3/CgIJ2V1fobO8wKeJOuoVoaObFgnCh3OWYqF1sMdFNsjHhOoEg4X7TmS1CJ6nyUDVnIZpT
	nKIFNkU4335pg0EKU6g2YFh4Uwp7dUTllr8/E1TxtUvQPlrSqCsT9wmW+Fzpc9CICJGlqBB8hx4
	lxtcaAXOCfS/GT
X-Received: by 2002:a05:7023:a56:20b0:1b6:1016:b3ed with SMTP id
 a92af1059eb24-1b618ea6e99mr1293967c88.14.1797000322106; Fri, 11 Dec 2026
 06:45:22 -0800 (PST)
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-7-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-7-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 15:44:44 +0100
X-Gm-Features: Aa3M54r5DUi902uqgSx-IQUn7pQVpJzg-7JPqxIj8xN2p4cU0yn7Qxxtn4_pKns
Message-ID: <CAG_fn=WeLXXmzTs-mWBuZuZEHWhaz9fNCvNyw8PYPwxygHFr-Q@mail.gmail.com>
Subject: Re: [PATCH v3 6/7] mm/page_ext: inline unchecked page extension lookup
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 8:01=E2=80=AFAM Muchun Song <songmuchun@bytedance.c=
om> wrote:
>
> The KMSAN runtime needs an unchecked page extension lookup that can be
> inlined into its uninstrumented compilation unit while page_ext.c remains
> instrumented.
>
> Provide an inline lookup for this use case while keeping the existing RCU
> checks for other callers.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Alexander Potapenko <glider@google.com>

> +static __always_inline struct page_ext *__page_ext_lookup(unsigned long =
pfn)

Can we document the preconditions for __page_ext_lookup() above?
(pfn must be valid, we must hold an RCU read-side lock or disable
preemption on !PREEMPT_RT)

Also, since this helper is only used by mm/page_ext.c and
mm/kmsan/shadow.c, would it make sense to keep it in mm/internal.h?
I have no strong preference.

> +{
> +       struct mem_section *section =3D __pfn_to_section(pfn);
> +       struct page_ext *page_ext =3D READ_ONCE(section->page_ext);
> +
> +       /*
> +        * The sanity checks the page allocator does upon freeing a page =
can
> +        * reach here before the page_ext arrays are allocated when feedi=
ng a
> +        * range of pages to the allocator for the first time during boot=
up or
> +        * memory hotplug.

Is the "before the page_ext arrays are allocated" part still valid?
