Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892864;
	b=garmaAVzdPirqH13XmvdBslxmAKEix1ThNsbU8IoeDnr2kKY+bhwB4SRrNX3l+49z1ZQ
	 9Gejbo48088dwhk+X5apqN2VC+VCinPbrP5W1boxYLQvELRzYDFqCbLsiOZRrRECZVrVj
	 y3qQ7vTq9CNKAF7bs+mB7aICDio9LVD7BVaugw3qIO4+oPhse7v8cK1sAO7ROdxUxD7A4
	 CqwyvmR00ZbBuOxy4QIVNndiS109F3x/G5+B69G7OjY4PaiRk63RoSyCodM3XQv3h4/Nk
	 naOe3pzRsDo5xmTYOuNAkszR2CYko4Sxmae+aC7hxsOF7j+KT72dbmaj3Sjv0HKWrwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892864;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=N+h6njREZfbwY1nS/Axy+amayKM26ktFdbwFCMYUoLI=;
	b=luW+ve212ubGlZKYTvMgZyY8WxZJtF3hiV62tH5tF6L4XZLH8INIlNhZ3FxZncn1zI/P
	 QATBCPtBa6lXQJu2EXLRbD8SQYoWb4KeLUZ2FgD1KXp+6ELi9LIqAylGjl4d5+PKm0orx
	 6M8kxoj8vBF4wHYR8u/dPz23LmY1TlDNyw3vku4HHO+RPb3J2xGhujQu79l+PZP+AtQ4n
	 KYV8SV0hFqRq1eR2u4LQ6zvywtXGZ9nsv0Hr5dZKL5QXyoSaTfWqjpKrgqlY2eY20LBWm
	 V+K3PHbDujiOuHlDEP5h3AKqtbGCiJFm1ZuEONrIL49J9vuK2bSWZrA8xooelKOtX7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=XIbENwip;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7DB606A6A0;
	Thu, 10 Dec 2026 08:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A7DB606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=XIbENwip
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 1DCEE270;
	Thu, 10 Dec 2026 09:51:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796892697;
	bh=By9IsiR04GQLnTBjiF96QzE+LgCrT/9mbcv8gCJb/Qg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=XIbENwipuZ/ZY39Kw8Rp0e9vHLzGyy1F5K3D+Zscd9klLaAY5oECxqLrN1F2ocyq3
	 AdKjYHGTwVR/Esxjjz8kVibblFMaNBVEOrlI47uRkdu3Kr/R/YJqLRmjSERxB0WSXI
	 qJJ6UIILw5hPRn0aW0lU+KrMrg28sTrcEjkqII9A=
Date: Thu, 10 Dec 2026 17:54:18 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Hans Zhang <18255117159@163.com>
Cc: dwaipayanray1@gmail.com, lukas.bulwahn@gmail.com, corbet@lwn.net,
	joe@perches.com, skhan@linuxfoundation.org, rdunlap@infradead.org,
	workflows@vger.kernel.org, linux-doc@vger.kernel.org,
	Nianlei Jiang <nl@viewing.cc>
Subject: Re: [PATCH] checkpatch: fix documented location of the BIT() macro
Message-ID: <20261210085418.GB1523100@killaraus.ideasonboard.com>
References: <20261210063256.1832615-1-18255117159@163.com>
 <20261210082338.GA1656552@killaraus.ideasonboard.com>
 <6f499121-d5ac-4e4e-b34d-aa0fe6aa4461@163.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <6f499121-d5ac-4e4e-b34d-aa0fe6aa4461@163.com>

On Thu, Dec 10, 2026 at 04:47:31PM +0800, Hans Zhang wrote:
> On 12/10/26 16:23, Laurent Pinchart wrote:
> > On Thu, Dec 10, 2026 at 02:32:56PM +0800, Hans Zhang wrote:
> >> Since commit 3945ff37d2f48 ("linux/bits.h: Extract common header for
> >> vDSO"), the BIT() macro is defined in include/vdso/bits.h rather than
> >> include/linux/bits.h, and its definition uses UL(1) instead of 1UL.
> >>
> >> Update the BIT_MACRO entry in checkpatch.rst to reference the correct
> >> header and the current definition.
> >>
> >> Co-developed-by: Nianlei Jiang <nl@viewing.cc>
> >> Signed-off-by: Nianlei Jiang <nl@viewing.cc>
> >> Signed-off-by: Hans Zhang <18255117159@163.com>
> >> ---
> >>   Documentation/dev-tools/checkpatch.rst | 4 ++--
> >>   1 file changed, 2 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/Documentation/dev-tools/checkpatch.rst b/Documentation/dev-tools/checkpatch.rst
> >> index 6139a08c34cd8..f8813ba7dbbf3 100644
> >> --- a/Documentation/dev-tools/checkpatch.rst
> >> +++ b/Documentation/dev-tools/checkpatch.rst
> >> @@ -794,9 +794,9 @@ Macros, Attributes and Symbols
> >>   
> >>     **BIT_MACRO**
> >>       Defines like: 1 << <digit> could be BIT(digit).
> >> -    The BIT() macro is defined via include/linux/bits.h::
> >> +    The BIT() macro is defined via include/vdso/bits.h::
> > 
> > That doesn't seem like a good idea.
> 
> Hello Laurent,
> 
> Thanks for the review.
> 
> You're right — include/linux/bits.h is the header kernel code should
> include; include/vdso/bits.h is only an internal detail of the vDSO
> split and shouldn't be included directly. I'll keep the documentation
> pointing at include/linux/bits.h and only fix the stale macro body
> (1UL -> UL(1)) in v2.
> 
> 
> I wonder if this is okay?
> 
> diff --git a/Documentation/dev-tools/checkpatch.rst 
> b/Documentation/dev-tools/checkpatch.rst
> index 6139a08c34cd8..99cb6fa0d90f6 100644
> --- a/Documentation/dev-tools/checkpatch.rst
> +++ b/Documentation/dev-tools/checkpatch.rst
> @@ -796,7 +796,7 @@ Macros, Attributes and Symbols
>       Defines like: 1 << <digit> could be BIT(digit).
>       The BIT() macro is defined via include/linux/bits.h::
> 
> -      #define BIT(nr)         (1UL << (nr))
> +      #define BIT(nr)         (UL(1) << (nr))

It's not worth the time of reviewers or maintainers. This is exactly the
kind of LLM-generated patch that can get @viewing.cc on my blocklist.

>     **CONST_READ_MOSTLY**
>       When a variable is tagged with the __read_mostly annotation, it is a
> 
> >>   
> >> -      #define BIT(nr)         (1UL << (nr))
> >> +      #define BIT(nr)         (UL(1) << (nr))
> >>   
> >>     **CONST_READ_MOSTLY**
> >>       When a variable is tagged with the __read_mostly annotation, it is a

-- 
Regards,

Laurent Pinchart
