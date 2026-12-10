Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891026;
	b=dPyNzhOtmf1pPNBKqMmlv4mqG/8/6GpA94QLPJ0RJSt8y1XOZSVLwS4oBgf3P14JJ8Kr
	 lIgdD3OooD21oO71fzA/DZiMoymgOHfSSASE1uhJF5PyksbC0uIoib84HWeilH9w4dvPD
	 f0gukQxTV8mMjPN92KHJ0OabZ+Ntdn1Dqo0fQOMC3dmuC3fgikjTYrGLTAIh9JYtoAIG9
	 CtvYrGiPhVdJMLTQRYtO338jaiakA9DoG83nb7DOsq1Gwr0hQ8QJakrY/m5P5/eWgYebn
	 y3anensrwk139N91ybulIz3lVc8Iz09BJ+h5ROcUu1csmI70GOK74Vx+Kpx2LLidPZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891026;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=2srgLKsECohQjzSw5AgvOm3LYUELdmxDTm/4gdfixUw=;
	b=1SgZ80SU2SwKakO9ad19HSi2mmKGO+2tFQ5hiFtXPL7itLEbmNkccrQDNfHOfUiXu4xr
	 zz3vIuUGXEgLQOJqyS+WxUfPhCkZW/0rESK16I6nFdGbCpLlc1NZfMjS9mbsXhDVgQodW
	 DrJiF0gPFrAW/STI8PjHj1GXjaQqiVae1mMftmWlM4mMvGKyUp0hu51gMFUvcn4QPBMLU
	 BFSJ8ICvAuX4Wk4BnS2Fcsn7L475mwNOi2gnKVLaspn+9UBrkPNnRx+KabTlTR9EmF3Eb
	 8MVcpAnW/xC45MseQ2TqbppukM4eHmhFi9FPQrInc2zwVfqjOaY1TSimjKunaXUC1eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=sMl02Wn0;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0879606A31A;
	Thu, 10 Dec 2026 08:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0879606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=sMl02Wn0
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id DB5D5270;
	Thu, 10 Dec 2026 09:20:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796890858;
	bh=UIYWMFZMfn57e56slOee7SUwYx3byzEGsg9bIkIFPrw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=sMl02Wn0HF7Sn+IbvJ9ohGW6MnAO82RrnDRhuAM6QhLfXNdfCUsKrH5wbNSREH0vw
	 CdC/PYoJGhPXReUjVp9HQiQBgP8Sgr+7agIRh6rWQORWaSzoJlDZT+9PgHABhvtFvZ
	 QN9FyKKLf3iMN7T5W7je/hD6JYGt8DARrCf4iiw4=
Date: Thu, 10 Dec 2026 17:23:38 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Hans Zhang <18255117159@163.com>
Cc: dwaipayanray1@gmail.com, lukas.bulwahn@gmail.com, corbet@lwn.net,
	joe@perches.com, skhan@linuxfoundation.org, rdunlap@infradead.org,
	workflows@vger.kernel.org, linux-doc@vger.kernel.org,
	Nianlei Jiang <nl@viewing.cc>
Subject: Re: [PATCH] checkpatch: fix documented location of the BIT() macro
Message-ID: <20261210082338.GA1656552@killaraus.ideasonboard.com>
References: <20261210063256.1832615-1-18255117159@163.com>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210063256.1832615-1-18255117159@163.com>

On Thu, Dec 10, 2026 at 02:32:56PM +0800, Hans Zhang wrote:
> Since commit 3945ff37d2f48 ("linux/bits.h: Extract common header for
> vDSO"), the BIT() macro is defined in include/vdso/bits.h rather than
> include/linux/bits.h, and its definition uses UL(1) instead of 1UL.
> 
> Update the BIT_MACRO entry in checkpatch.rst to reference the correct
> header and the current definition.
> 
> Co-developed-by: Nianlei Jiang <nl@viewing.cc>
> Signed-off-by: Nianlei Jiang <nl@viewing.cc>
> Signed-off-by: Hans Zhang <18255117159@163.com>
> ---
>  Documentation/dev-tools/checkpatch.rst | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/dev-tools/checkpatch.rst b/Documentation/dev-tools/checkpatch.rst
> index 6139a08c34cd8..f8813ba7dbbf3 100644
> --- a/Documentation/dev-tools/checkpatch.rst
> +++ b/Documentation/dev-tools/checkpatch.rst
> @@ -794,9 +794,9 @@ Macros, Attributes and Symbols
>  
>    **BIT_MACRO**
>      Defines like: 1 << <digit> could be BIT(digit).
> -    The BIT() macro is defined via include/linux/bits.h::
> +    The BIT() macro is defined via include/vdso/bits.h::

That doesn't seem like a good idea.

>  
> -      #define BIT(nr)         (1UL << (nr))
> +      #define BIT(nr)         (UL(1) << (nr))
>  
>    **CONST_READ_MOSTLY**
>      When a variable is tagged with the __read_mostly annotation, it is a

-- 
Regards,

Laurent Pinchart
