Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840008;
	b=kMY5BoRa8zvyr858EPf0W381Z2b9QhAhmxvlWjU7F2RbDFrEvTcXfHaKBg6F4JjFMar7
	 q7f80aB9e9TqQsjYCaiR5QKZ3KpKrYq1lIOsxDFPPGHhnDJEs5qhbGQ7Gip5d8dKLPyAd
	 xF0SJNCU4ZaCaiAXZNzE/gBKb26/vYBSK9KVlru5AObrLM5YCLGCzQyvHM/fskIOMIlU7
	 odTQ2a39hDCKxlqGDnZZTqE2f/fWHAfxfNKKu8PlhOqtdikKqnxQ3YH9gMp6N9AOcCUR2
	 owL4WbB40/6rJiNjIsA5chnSJZ7wFQ+uL/URPOKnpuHP6WxmxBsWU1GXWpgst+8GUWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=NNZnNWnFMKU/XDOIW7+iNUuD226OQkrQik6feYOAL7s=;
	b=vNJVmEh4P8b17I1zFjF2dKXnS0mdyfa2CN5fgDB9XhHy+e5JBXoSwvIkZIjI4NWC1fvz
	 /nroXPwWPU2atgpsJ2c5nDkmeFdlM0D30wJiTlS3l/48HlmSW6R1/cZxZZl0AQNRKxEnl
	 bHBgpdkiWEsaTazV/mZjUJ9Ani5qQcX9j9RPXSxyjG6AJ5CAxlcX8d56NDz3sVSXzKpy2
	 CXwKTOxUBsttTfB8d3KD77mVIkDn7oeliDotdKy10/EpJfaQiuy6GZDlFtJAYott28zzc
	 P+BNtyW6IN+8TSlH1i4FzZsJdrvQHqTLoCVqQvsOqhMQsCkVvcjLvjR6gInYQbpLOyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rICAh9RG;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335D9606A698
	for <workflows@vger.kernel.org>; Wed,  9 Dec 2026 18:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 335D9606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rICAh9RG
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b315dd057bso6267217b3.1
        for <workflows@vger.kernel.org>; Wed, 09 Dec 2026 10:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840007; x=1797444807; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NNZnNWnFMKU/XDOIW7+iNUuD226OQkrQik6feYOAL7s=;
        b=rICAh9RGaBKoATHOzNbIZywfQKP6um8N9bgL/OaC9r1789hyvozvLyiCc24MN3vF/u
         TPVvkHq3K1Okto2+kod6omy2ZLgZXnovSwAeg2h2KmUrdiRwiyNvNKYQOz23gFjgYaWD
         V/lQVQmBfehpppVMgjPuV55Cmm6nw7fp1XUfo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840007; x=1797444807;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NNZnNWnFMKU/XDOIW7+iNUuD226OQkrQik6feYOAL7s=;
        b=tnRAInK9t2VuCftwu9xrTXQ+Pk9inRuOSyhKtQ63tR/TGX9TrYcPt6MPqDQRqA/pY1
         3rbV+UZ+7a01sCjnMvXy+DrM/LtN8qLJ1kBZ/LKrtVUwo64scsu+KW41ipm9UgTc3zG4
         xu1QlLbk1UezLttNFOq+i3i6FI1dIRTs9B7+h2AgdPMErVw/XmuegWuW01qZOwYrVrsM
         UZh3CpcS4z02DnBChMf/caIK73Con0ayjTYBXl8S+bkcYEyrNKTDN8ynn8eLGnJJzNe+
         SzblbgzLqxtmMDNiXrnJQY1l0nSzUWR6LodgD3VxakVeA6U/w6fBkiiDYyF7Eoa1NHin
         4Ong==
X-Forwarded-Encrypted: i=1; AL+hErFckMrm1LSIXooPyh8UzN2FiFH+QjqnWUY4zzXtw8j/CEnEJiIQ+IJUJ9nocfbHKX4AAoMh7f8mMQQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+EcmWEZcnU1kBAejEof02Ds33vYgsnLUuTqjQ5Yq9xzqNfTta
	d5KgaypQ9LQ/wQV4Zuja1vqwRitHyCEhRsO8tgRj9gk+qPL3wkhIDvTOsJS6f30VOnY=
X-Gm-Gg: AZFdTZfmYxPu+R95Z0oF9nwqEnSO8bZv8jTVRwbw8Hj5s3cS8iGvHrEABeZAPyQH0Bx
	NHE6Ja8otrSFjmfcf0ERRlUeH2kp8eLQvZXtkPSu+BoLGxluJ7x42LmMr9caMrws3D2iBpJgC5K
	G7UlFon1Wt3NpGXUKG6xTy6mwfGcbt941TGjA55FUXvdnn2zgSOwfV6zlNxrw6Fx5HDh8jSaGLp
	DrLirC1SLiCNzVOPTaW+85E8QPsDGQCNGqsiCD6xUnJMWdFhvJ7dun5ogIVduHzOx90pKoIoBX5
	ORlnB7Kok4d32e1J9d5frG/QyXgYaE+lSMZIDFzEj6oQFMtmEFyDbJ4DMZ5Bo6R72xEOOXHJhxV
	Kqgnfx6upi2dbc1ZbOwyj7GA3okHNgUSuvZV+X9NpSONtf+p8c+mLyaLC9PJJRqXBAbUqO0C79f
	wELfbDcHJ6t/bsPBOmMGcoOY1ImBM3ix3oRJnSUDLqzTbAbheXwqxSTYQSpmC3VaTfHLEYdv06L
	lBoSrovVxmXyEPFqKhYuxZVYV5O2yiSiBplFmfE8rxnDf1X5GiiNw9/UH0PAEa3OxruogSd4dF0
	WrczPCegR+nIDUaQnyZuNec34JFkxWpk6swtM6DASOKWMH2+a1rBFhyNbrOehdUOY2PlwizvuF9
	1h+9jmcoPNHfUmwrTupIfKwUp6nKVmxKH9NweXKy3pDQQ3ymA8L++N5dCqLZOrOxwBZREDoUv32
	ujFPNjISRSTx5XyHuqWtYH7xFOCeUqEg0uT4mE4iAcXBbnwLosibvlnTe/6uT3Q5uGK/CsB8Mft
	6+QbkkDrbwdFyYBNPo=
X-Received: by 2002:a05:690c:288:b0:8ae:87e7:9ab8 with SMTP id 00721157ae682-8b735b52153mr17965737b3.67.1796840007280;
        Wed, 09 Dec 2026 10:13:27 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736690c36sm13291687b3.22.2026.12.09.10.13.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:13:26 -0800 (PST)
Date: Wed, 09 Dec 2026 13:13:25 -0500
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
In-Reply-To: <axkM7WrnKJHpWJdz@gpd4>
References: <cover.1796791543.git.chris@chrisdown.name>
 <cbfafb59e6bbc9a272cf03df5d227502f929ea0a.1796791543.git.chris@chrisdown.name>
 <axj6dhTYcwJt1NvX@gpd4> <axkGMTSEjFALAj1i@chrisdown.name>
 <axkM7WrnKJHpWJdz@gpd4>
Message-ID: <axmaRXA-jYyn-U6I@chrisdown.name>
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

Andrea Righi writes:
>I think stopping makes sense if a posted patch already fixes the bug. If
>the search turns up only a report, the bug still needs a fix. I'd have
>the assistant carry on with writing and verifying one.
[...]
>Maybe we can write explicitly to link any earlier report or fix in the
>final response, alongside the proposed patch if one was needed.

Hmm, my only concern would be that a report thread can already have
someone saying they're looking into it, and then the assistant would go
ahead and write a second fix anyway. But I do think it makes sense. Let's
try it and see how it goes.

I've done that in v3, with one addition: if only a report turns up, the
assistant reads its thread first, and still stops if someone there is
already working on a fix.
